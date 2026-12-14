function PlayMoviesWithoutGapDemo2(moviename)
% PlayMoviesWithoutGapDemo2(moviename)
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
% 이 방법은 연속으로 끊김 없이 많은 동영상 파일을 재생할 때 'movie' 객체를
% 하나만 사용합니다. 장점은 사용이 간단하고, 동영상들이 눈에 띄는 지연 없이
% 연달아 재생되어야 한다는 점에서 최고의 품질을 얻을 수 있다는 것입니다.
% 단점은 유연성이 떨어진다는 것입니다. 이 방법은 모든 동영상의 영상 크기,
% 색심도, 포맷, 화면비, 재생 프레임레이트가 정확히 같을 때만 동작합니다.
% 파일 이름, 내용, 길이만 달라도 됩니다. 그 밖의 차이가 있으면 오작동을
% 일으키며, 심지어 Matlab이나 Octave가 강제로 종료될 수도 있습니다!
%
% 포맷이 다른 동영상도 처리할 수 있는 더 유연한 방법이 필요하다면
% PlayMoviesWithoutGapDemo1의 방법을 사용하세요. 그 방법은 임의의 동영상을
% 처리할 수 있지만, 동영상 사이에 작은 간격이 생길 가능성이 더 높습니다.
%
% History: 14.03.2012  mk  Wrote it, derived from PlayMoviesWithoutGapDemo1.

AssertOpenGL;

if nargin < 1
    moviename = '*.mov' %#ok<NOPRT>
end

% KbName을 통합 모드로 전환합니다. 모든 플랫폼에서 OS-X 플랫폼의 키 이름을
% 사용하므로 이 스크립트를 여러 플랫폼에서 이식성 있게 쓸 수 있습니다:
KbName('UnifyKeyNames');
esc=KbName('ESCAPE');

try
    % 온스크린 창을 엽니다:
    screen=max(Screen('Screens'));
    win = Screen('OpenWindow', screen, 128);
    
    Screen('Flip',win);
    abortit = 0;
    
    % 디렉터리와 패턴으로부터 동영상 파일 목록 전체를 가져옵니다:
    moviefiles=dir(moviename);
    for i=1:size(moviefiles,1)
        moviefiles(i).name = [ pwd filesep moviefiles(i).name ];
    end
    
    % 재생 속도(playbackrate)는 기본값이 1입니다:
    rate=1;
    
    % 첫 동영상을 불러옵니다. 동기(블로킹) 방식 로딩입니다:
    iteration = 1;
    moviename=moviefiles(mod(iteration, size(moviefiles,1))+1).name;
    [movie movieduration fps imgw imgh] = Screen('OpenMovie', win, moviename);
    
    fprintf('ITER=%i::', iteration);
    fprintf('Movie: %s  : %f seconds duration, %f fps, w x h = %i x %i...\n', moviename, movieduration, fps, imgw, imgh);
    
    % 동영상 재생을 시작합니다. 이렇게 하면 실시간 재생 시계와
    % 오디오 트랙(있는 경우)의 재생이 시작됩니다.
    % 재생 속도(playbackrate) = rate, 오디오 볼륨 1.0 == 100%로 'movie'를
    % 재생합니다.
    Screen('PlayMovie', movie, rate, 0, 1.0);
    
    prefetched = 0;
    lastpts = -1;
    
    % ESC 키를 누를 때까지 무한 루프로 실행합니다:
    while abortit < 2
        % 다음 동영상에 대한 기본 정보를 표시합니다. 뒤따르는 모든 동영상의
        % 다른 정보(fps, 길이, 너비, 높이)는 알 수 없으므로 이름만 표시합니다.
        % 어차피 moviename과 길이를 제외한 모든 속성은 처음 연 동영상의
        % 알려진 속성과 일치해야 하므로 큰 문제는 아닙니다...
        fprintf('ITER=%i::', iteration);
        fprintf('Movie: %s ...\n', moviename);
        
        i=0;
        
        % (현재 재생 중인 영상 다음의) 다음 파일 이름을 가져옵니다:
        iteration=iteration + 1;
        moviename=moviefiles(mod(iteration, size(moviefiles,1))+1).name;
        
        t1 = GetSecs;
        
        % 재생 루프: 비디오 프레임을 가져와 화면에 표시합니다...
        while 1
            i=i+1;
            if abs(rate) > 0
                % 현재 재생 시간과 소리에 맞춰 동영상의 다음 프레임을
                % 반환합니다.
                % tex는 Texture 핸들이거나, 아직 새 프레임이 준비되지 않았으면
                % 0입니다. pts = 초 단위의 제시 타임스탬프(presentation
                % timestamp)입니다.
                [tex pts] = Screen('GetMovieImage', win, movie, 1);
                
                % 유효한 Texture가 반환되었나요?
                if tex < 0
                    % 아니요. 이 동영상의 끝에 도달했다는 뜻입니다.
                    % 모든 동영상을 완전히 끊김 없이 순환 재생하므로
                    % 재생 중 문제가 생기지 않는 한 실제로는 일어나지
                    % 않아야 합니다.
                    break
                end
                
                if tex > 0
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
            if (keyIsDown && keyCode(esc))
                % 데모 중단 플래그를 설정합니다.
                abortit = 2;
                break;
            end
            
            % 현재 동영상 재생 시작 직후(제시 타임스탬프가 0보다 큰 것으로
            % 확인됨)에 다음 동영상을 재생 대기열에 넣습니다:
            if prefetched==0 && pts > 0
                % 백그라운드 비동기 로딩 작업을 대기열에 넣습니다.
                % 비동기 플래그를 2로 설정하고 반환 값은 조회하지 않습니다.
                % 새 동영상 'moviename'이 뒤를 이어야 할 동영상의 'movie'
                % 핸들을 전달합니다:
                Screen('OpenMovie', win, moviename, 2, movie);
                prefetched=1;
            end
            
            % 다음 동영상의 재생이 시작된 시점을 감지합니다. 제시
            % 타임스탬프가 한 바퀴 돌아(래핑) 바뀐 것으로 감지합니다:
            if prefetched==1 && pts < lastpts
                % 새 동영상이 시작되었습니다. 다음 동영상 파일을 선택하기
                % 위해 바깥쪽 루프를 한 번 더 실행합니다:
                prefetched = 0;
                lastpts = -1;
                break;
            end
            
            % 재생 시간을 기록합니다:
            lastpts = pts;
        end
        
        % 마지막으로 재생한 동영상에 대한 통계를 출력합니다:
        telapsed = GetSecs - t1 %#ok<NOPRT,NASGU>
        finalcount=i %#ok<NOPRT,NASGU>
        
        % 새 동영상의 재생이 이미 시작되었으므로 재생 루프로 바로 다시
        % 들어가면 됩니다:
    end
    
    % 재생 종료 - 동영상을 중지하고 닫습니다:
    Screen('PlayMovie', movie, 0);
    Screen('CloseMovie', movie);
    
    % 화면을 닫습니다:
    sca;
    
    % 완료.
    return;
catch %#ok<CTCH>
    % 오류 처리: 모든 창과 동영상을 닫고 모든 리소스를 해제합니다.
    sca;
    psychrethrow(psychlasterror);
end
