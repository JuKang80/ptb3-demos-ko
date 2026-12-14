function PlayDualMoviesDemo(moviename)
%
% PlayDualMoviesDemo(moviename)
%
% 이 데모는 유효한 moviename 패턴을 받습니다. 예를 들어
% moviename='*.mpg'라고 하면 현재 작업 디렉터리에서 그 패턴과 이름이
% 일치하는 모든 동영상을 재생합니다. '*.mpg' 패턴이라면 현재 디렉터리의
% 모든 MPEG 파일을 재생하게 됩니다.
%
% 이 데모는 자동 비동기 재생을 사용해 영상과 소리를 동기화하여 재생합니다.
% 각 동영상은 끝까지 재생된 뒤 처음으로 되감아 다시 재생됩니다.
% Cursor-Up/Down 키를 누르면 동영상을 일시정지/재개하고 재생 속도를
% 높이거나 낮춥니다.
% 왼쪽/오른쪽 화살표 키는 1초 단위로 건너뜁니다. SPACE 키는 목록의 다음
% 동영상으로 넘어갑니다. ESC 키는 데모를 종료합니다.
%

% History:
% 10/30/05  mk  Wrote it.
% 06/17/13  mk  Cleanup.

if nargin < 1
    moviename = '*.mov';
end;

% KbName을 통합 모드로 전환합니다. 모든 플랫폼에서 OS-X 플랫폼의 키 이름을
% 사용하므로 이 스크립트를 여러 플랫폼에서 이식성 있게 쓸 수 있습니다:
KbName('UnifyKeyNames');

space=KbName('SPACE');
esc=KbName('ESCAPE');
right=KbName('RightArrow');
left=KbName('LeftArrow');
up=KbName('UpArrow');
down=KbName('DownArrow');
shift=KbName('RightShift');

try
    % 자식 프로세스 보호
    AssertOpenGL;
    
    % 회색 배경:
    background=[128, 128, 128];
    
    % 온스크린 창을 엽니다:
    screen=max(Screen('Screens'));
    win = Screen('OpenWindow', screen, background);
    
    % 초기 화면을 표시하고 retrace에 동기화합니다:
    Screen('Flip',win);
    iteration=0;
    abortit=0;
    
    % 디렉터리와 패턴으로부터 동영상 파일 목록 전체를 가져옵니다:
    moviefiles=dir(moviename);
    for i=1:size(moviefiles,1)
        moviefiles(i).name = [ pwd filesep moviefiles(i).name ];
    end
    
    % ESC 키를 누를 때까지 계속 실행되는 무한 루프:
    while (abortit<2)
        iteration=iteration + 1;
        moviename=moviefiles(mod(iteration, size(moviefiles,1))+1).name;
        moviename2=moviefiles(mod(iteration+1, size(moviefiles,1))+1).name;
        
        % 동영상 파일을 열고 동영상의 기본 정보를 가져옵니다:
        [movie movieduration fps imgw imgh] = Screen('OpenMovie', win, moviename);
        fprintf('Movie1: %s  : %f seconds duration, %f fps...\n', moviename, movieduration, fps);
        rect1=SetRect(1,1,imgw,imgh);
        % 두 번째 동영상 파일을 열고 기본 정보를 가져옵니다:
        [movie2 movieduration fps imgw imgh] = Screen('OpenMovie', win, moviename2);
        fprintf('Movie2: %s  : %f seconds duration, %f fps...\n', moviename2, movieduration, fps);
        rect2=SetRect(1,1,imgw,imgh);
        rect2=AdjoinRect(rect2, rect1, RectRight);
        
        i=0;
        
        % 동영상의 시작 지점(시간 인덱스 0)으로 이동합니다:
        Screen('SetMovieTimeIndex', movie, 0);
        Screen('SetMovieTimeIndex', movie2, 0);
        
        rate=1;
        
        % 동영상 재생을 시작합니다. 이렇게 하면 실시간 재생 시계와
        % 오디오 트랙(있는 경우)의 재생이 시작됩니다.
        % 'movie'를 재생 속도(playbackrate) = 1, 무한 반복(endless loop=1),
        % 음량 1.0 == 100%로 재생합니다.
        Screen('PlayMovie', movie, rate, 1, 1.0);
        Screen('PlayMovie', movie2, rate, 1, 1.0);
        
        t1 = GetSecs;
        
        % 무한 재생 루프: 비디오 프레임을 가져와 표시합니다...
        while(1)
            i=i+1;
            if (abs(rate)>0)
                % 현재 재생 시간과 소리에 맞춰 동영상의 다음 프레임을 가져옵니다.
                % tex는 Texture 핸들이거나, 아직 새 프레임이 준비되지 않았으면
                % 0입니다.
                tex = Screen('GetMovieImage', win, movie, 0);
                tex2 = Screen('GetMovieImage', win, movie2, 0);
                
                % 유효한 Texture가 반환되었나요?
                if tex > 0
                    % 새 Texture를 화면에 즉시 그립니다:
                    Screen('DrawTexture', win, tex, [], rect1);
                    % Texture를 해제합니다:
                    Screen('Close', tex);
                end
                
                % 두 번째 Texture가 유효하게 반환되었나요?
                if tex2 > 0
                    % 새 Texture를 화면에 즉시 그립니다:
                    Screen('DrawTexture', win, tex2, [], rect2);
                    % Texture를 해제합니다:
                    Screen('Close', tex2);
                end
                
                % 갱신할 내용이 있으면 화면을 갱신합니다:
                if (tex > 0 || tex2 > 0)
                    % clearmode=1, 즉 Flip할 때 화면을 지우지 않는 모드를
                    % 사용합니다. 깜박임을 막기 위해 필요합니다...
                    Screen('Flip', win, 0, 1);
                else
                    % 다음 확인 전에 잠시 대기합니다...
                    WaitSecs('YieldSecs', 0.001);
                end
            end
            
            % 중단 요청을 확인합니다:
            abortit=0;
            [keyIsDown,secs,keyCode]=KbCheck; %#ok<ASGLU>
            if (keyIsDown==1 && keyCode(esc))
                % 데모 중단 플래그를 설정합니다.
                abortit=2;
                break;
            end
            
            if (keyIsDown==1 && keyCode(space))
                % while 루프를 빠져나갑니다. 그러면 다음 동영상을 불러옵니다...
                break;
            end
            
            if (keyIsDown==1 && keyCode(right))
                % 재생 시간을 1초 앞으로 이동합니다:
                Screen('SetMovieTimeIndex', movie, Screen('GetMovieTimeIndex', movie) + 1);
                Screen('SetMovieTimeIndex', movie2, Screen('GetMovieTimeIndex', movie2) + 1);
            end;
            
            if (keyIsDown==1 && keyCode(left))
                % 재생 시간을 1초 뒤로 이동합니다:
                Screen('SetMovieTimeIndex', movie, Screen('GetMovieTimeIndex', movie) - 1);
                Screen('SetMovieTimeIndex', movie2, Screen('GetMovieTimeIndex', movie2) - 1);
            end
            
            if (keyIsDown==1 && keyCode(up))
                % 재생 속도를 1만큼 높입니다.
                KbReleaseWait;
                if (keyCode(shift))
                    rate=rate+0.1;
                else
                    rate=round(rate+1);
                end;
                Screen('PlayMovie', movie, rate, 1, 1.0);
                Screen('PlayMovie', movie2, rate, 1, 1.0);
            end
            
            if (keyIsDown==1 && keyCode(down))
                % 재생 속도를 1만큼 낮춥니다.
                KbReleaseWait;
                if (keyCode(shift))
                    rate=rate-0.1;
                else
                    rate=round(rate-1);
                end;
                Screen('PlayMovie', movie, rate, 1, 1.0);
                Screen('PlayMovie', movie2, rate, 1, 1.0);
            end
        end
        
        fprintf('Elapsed time %f secs, count %i.\n', GetSecs - t1, i);
        
        Screen('Flip', win);
        Screen('Flip', win);
        
        % 모든 키가 떼어질 때까지 기다립니다:
        KbReleaseWait;
        
        % 완료. 재생을 중지합니다:
        Screen('PlayMovie', movie, 0);
        Screen('PlayMovie', movie2, 0);
        
        % 동영상 객체를 닫습니다:
        Screen('CloseMovie', movie);
        Screen('CloseMovie', movie2);
    end
    
    % 화면을 닫습니다.
    sca;
    
    % 완료.
    return;
catch %#ok<CTCH>
    % 오류 처리: 모든 창과 동영상을 닫고 모든 리소스를 해제합니다.
    sca;
end
