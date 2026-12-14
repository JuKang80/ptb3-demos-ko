function PlayMoviesWithoutGapDemo1(moviename)
%
% PlayMoviesWithoutGapDemo1(moviename)
%
% 이 데모는 유효한 moviename 패턴을 받습니다. 예를 들어
% moviename='*.mpg'라고 하면 현재 작업 디렉터리에서 그 패턴과 이름이
% 일치하는 모든 동영상을 재생합니다. '*.mpg' 패턴이라면 현재 디렉터리의
% 모든 MPEG 파일을 재생하게 됩니다.
%
% ESC 키를 누르면 데모가 종료됩니다.
%
% 동영상은 하나씩 차례로 재생됩니다. 비동기 로딩을 사용해 동영상 i의 끝과
% 동영상 i+1의 시작 사이에 눈에 띄는 간격을 최소화하려고 합니다. 동영상
% i를 재생하는 동안 Psychtoolbox에 다음 동영상 i+1을 백그라운드에서 불러오도록
% 요청하므로 동영상 i+1의 시작 시간이 최소화됩니다.
%
% 모든 동영상이 그 데모에서 설명하는 제약 조건을 만족하는 경우 사용할 수 있는
% 더 효율적이고 더욱 "끊김 없는" 해법은 PlayMoviesWithoutGapDemo2를 참고하세요.

% History:
% 05-May-2006  mk  Wrote it.
% 29-Mar-2017  mk  Bug fixes, refinements.

AssertOpenGL;

if nargin < 1
    moviename = '*.mov' %#ok<NOPRT>
end

% KbName을 통합 모드로 전환합니다. 모든 플랫폼에서 OS-X 플랫폼의 키 이름을
% 사용하므로 이 스크립트를 여러 플랫폼에서 이식성 있게 쓸 수 있습니다:
KbName('UnifyKeyNames');

esc=KbName('ESCAPE');

try
    % 자식 프로세스 보호
    AssertOpenGL;
    background=[128, 128, 128];
    
    % 온스크린 창을 엽니다:
    screen=max(Screen('Screens'));
    win = Screen('OpenWindow', screen, background);
    
    % 초기 화면을 표시하고 타임스탬프에 동기화합니다:
    Screen('Flip',win);
    abortit = 0;
    
    % 디렉터리와 패턴으로부터 동영상 파일 목록 전체를 가져옵니다:
    moviefiles=dir(moviename);
    for i=1:size(moviefiles,1)
        moviefiles(i).name = [ pwd filesep moviefiles(i).name ];
    end
    
    % 재생 속도(playbackrate)의 기본값은 1입니다:
    rate=1;
    
    % 첫 동영상을 불러옵니다. 동기(블로킹) 방식 로딩입니다:
    iteration = 1;
    moviename=moviefiles(mod(iteration, size(moviefiles,1))+1).name;
    [movie movieduration fps imgw imgh] = Screen('OpenMovie', win, moviename);
    
    % 동영상 재생을 시작합니다. 이렇게 하면 실시간 재생 시계와
    % 오디오 트랙(있는 경우)의 재생이 시작됩니다.
    % 'movie'를 재생 속도(playbackrate) = 1, 음량 1.0 == 100%로 재생합니다.
    Screen('PlayMovie', movie, rate, 0, 1.0);
    
    prefetched=0;
    newmovie = -1;
    
    % ESC 키를 누를 때까지 계속 실행되는 무한 루프:
    while abortit < 1
        % 동영상의 기본 정보를 표시합니다:
        fprintf('ITER=%i::', iteration);
        fprintf('Movie: %s  : %f seconds duration, %f fps, w x h = %i x %i...\n', moviename, movieduration, fps, imgw, imgh);
        
        i=0;
        
        % 다음 파일의 moviename을 가져옵니다:
        iteration=iteration + 1;
        moviename=moviefiles(mod(iteration, size(moviefiles,1))+1).name;

        t1 = GetSecs;
        
        % 재생 루프: 비디오 프레임을 가져와 표시합니다...
        while(1)
            i=i+1;
            if (abs(rate)>0)
                % 현재 재생 시간과 소리에 맞춰 동영상의 다음 프레임을 가져옵니다.
                % tex는 Texture 핸들이거나, 아직 새 프레임이 준비되지 않았으면
                % 0입니다. pts = 초 단위의 제시 타임스탬프(Presentation timestamp)입니다.
                [tex pts] = Screen('GetMovieImage', win, movie, 1);
                
                % 유효한 Texture가 반환되었나요?
                if tex<0
                    % 아니요. 이 동영상의 끝에 도달했다는 뜻입니다.
                    % 루프를 빠져나와 다음 동영상을 준비합니다:
                    break;
                end
                
                if (tex>0)
                    % 예. 새 Texture를 화면에 즉시 그립니다:
                    Screen('DrawTexture', win, tex);
                    
                    % 화면을 갱신합니다:
                    Screen('Flip', win);
                    
                    % Texture를 해제합니다:
                    Screen('Close', tex);
                end
            end
            
            % 사용자의 중단 여부를 확인합니다:
            abortit = 0;
            [keyIsDown,secs,keyCode]=KbCheck; %#ok<ASGLU>
            if (keyIsDown==1 && keyCode(esc))
                % 데모 중단 플래그를 설정합니다.
                abortit = 1;
                break;
            end
            
            % 현재 동영상의 재생이 시작된 지 0.5초 뒤에 다음 동영상의
            % 백그라운드 로딩을 시작합니다:
            if prefetched==0 && pts > 0.5
                % 백그라운드 비동기 로딩 작업을 시작합니다:
                % 비동기 플래그를 1로 설정하고 반환값은 조회하지 않습니다:
                Screen('OpenMovie', win, moviename, 1);
                prefetched = 1;
            end
            
            % 다음 동영상의 비동기 로딩이 이미 시작되었고 현재 동영상이 끝나기까지
            % 0.5초 미만 남았다면, 비동기 로딩 작업을 마무리하고 새 동영상의 재생을
            % 시작해 미리 처리할 수 있는 시간을 확보합니다:
            if prefetched==1 && movieduration - pts < 0.5
                % 현재 동영상이 끝나기까지 0.5초 미만 남았습니다. 다음 동영상의
                % 재생을 시작해 봅니다:
                
                % 동영상을 엽니다. 현재 동영상을 재생하는 동안 이미 미리 불러오기
                % (prefetch)가 끝났어야 하므로 이 작업은 시간이 거의 걸리지
                % 않습니다. 로딩이 끝나지 않았다면 이 명령은 동영상이 실제로
                % 준비될 때까지 Matlab의 실행을 멈춥니다.
                [newmovie newmovieduration newfps newimgw newimgh] = Screen('OpenMovie', win, moviename);
                
                % 재생을 시작합니다:
                Screen('PlayMovie', newmovie, rate, 0, 1.0);
                
                prefetched = 2;
            end
        end
        
        telapsed = GetSecs - t1 %#ok<NOPRT,NASGU>
        finalcount=i %#ok<NOPRT,NASGU>
        
        % 이전 동영상 처리가 끝났습니다. 재생을 중지합니다:
        Screen('PlayMovie', movie, 0);
        
        % 동영상 객체를 닫습니다:
        Screen('CloseMovie', movie);
        
        % 이제 'newmovie'가 현재 'movie'가 됩니다:
        if prefetched == 2
            movie = newmovie;
            movieduration = newmovieduration;
            fps = newfps;
            imgw = newimgw;
            imgh = newimgh;
            if ~abortit
                prefetched = 0;
            end
        end

        % 새 동영상의 재생이 이미 시작되었으므로 재생 루프로 바로
        % 다시 들어가면 됩니다:
    end
    
    % 동영상 재생 종료. 정리하고 빠져나갑니다:
    if prefetched == 1
        % 동영상의 미리 불러오기(prefetch) 작업이 아직 진행 중입니다.
        % 동영상이 열릴 때까지 기다린 뒤 닫아서 깔끔하게 마무리해야 합니다.
        newmovie = Screen('OpenMovie', win, moviename);
        prefetched = 2;
    end
    
    if prefetched == 2
        % 미리 불러온 새 동영상의 재생이 시작되었습니다. 중지하고
        % 닫아야 합니다:
        Screen('PlayMovie', newmovie, 0);
        Screen('CloseMovie', newmovie);
    end
    
    % 화면을 닫습니다.
    Screen('Close', win);
    
    % 완료.
    return;
catch %#ok<CTCH>
    % 오류 처리: 모든 창과 동영상을 닫고 모든 리소스를 해제합니다.
    sca;
end
