function PlayDualMoviesTutorial(moviename)
%
% PlayDualMoviesTutorial(moviename)
%
% 이 데모는 유효한 동영상 파일 이름 패턴(예: moviename='*.mpg')을 입력받아,
% 현재 작업 디렉터리에서 그 패턴과 이름이 일치하는 모든 동영상을 재생합니다.
% 예를 들어 '*.mpg' 패턴을 주면 현재 디렉터리의 모든 MPEG 파일을 재생합니다.
%
% 이 데모는 비동기 자동 재생을 사용해 영상과 소리를 동기화합니다.
% 각 동영상은 끝까지 재생된 뒤 처음으로 되감아 다시 재생됩니다.
% Cursor-Up/Down 키를 누르면 동영상을 일시정지/재개하고 재생 속도를 높이거나 낮춥니다.
% 좌우 화살표 키는 1초 단위로 이동합니다. SPACE는 목록의 다음 동영상으로 넘어가고,
% ESC는 데모를 종료합니다.
%

% History:
% 10/30/05  mk  Wrote it.
% 06/17/13  mk  Cleaned up.

if nargin < 1
    moviename = '*.mov';
end

% KbName을 통합 모드로 전환합니다. 모든 플랫폼에서 OS-X 플랫폼의 키 이름을
% 사용하게 되어 스크립트를 이식성 있게 만듭니다:
KbName('UnifyKeyNames');
space=KbName('SPACE');
esc=KbName('ESCAPE');
right=KbName('RightArrow');
left=KbName('LeftArrow');
up=KbName('UpArrow');
down=KbName('DownArrow');

try
    % 안전장치: OpenGL 기반 Psychtoolbox인지 확인합니다
    AssertOpenGL;
    
    % 화면 창을 엽니다:
    screen=max(Screen('Screens'));
    [win, scr_rect] = Screen('OpenWindow', screen, 0, [], [], [], 0, [], kPsychNeedFastBackingStore);
    Screen('BlendFunction', win, GL_SRC_ALPHA, GL_ONE_MINUS_SRC_ALPHA);
    
    % 투명도 마스크로 사용할 Luminance+Alpha 행렬을 만듭니다:
    % Layer 1(Luminance)은 'backgroundcolor'로 채웁니다.
    transLayer=2;
    ms=200;
    [x,y]=meshgrid(-ms:ms, -ms:ms);
    maskblob=ones(2*ms+1, 2*ms+1, transLayer) * 255;
    % Layer 2(투명도, 즉 Alpha)는 가우시안 투명도 마스크로 채웁니다.
    xsd=ms/2.2;
    ysd=ms/2.2;
    maskblob(:,:,transLayer)=round(255 - exp(-((x/xsd).^2)-((y/ysd).^2))*255);
    
    % 투명도 마스크 Texture 하나를 만듭니다:
    masktex=Screen('MakeTexture', win, maskblob);
    
    % 초기 화면을 표시하고 타임스탬프에 동기화합니다:
    Screen('Flip',win);
    iteration=2;
    abortit=0;
    
    % 디렉터리와 패턴에서 동영상 파일 전체 목록을 가져옵니다:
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
        [xc yc] = RectCenter(rect2);
        SetMouse(xc, yc, win);
        i=0;
        
        % 동영상의 시작 지점(시간 인덱스 0)으로 이동합니다:
        Screen('SetMovieTimeIndex', movie, 0);
        Screen('SetMovieTimeIndex', movie2, 0);
        
        rate=1;
        
        % 동영상 재생을 시작합니다. 실시간 재생 시계와 오디오 트랙(있는 경우)의
        % 재생이 함께 시작됩니다.
        % 'movie'를 재생 속도 1, 무한 반복(endless loop=1),
        % 음량 1.0(100%)으로 재생합니다.
        Screen('PlayMovie', movie, rate, 1, 1.0);
        Screen('PlayMovie', movie2, rate, 1, 1.0);
        
        angle=0;
        alpha=1;
        
        % 무한 재생 루프: 비디오 프레임을 가져와 표시합니다...
        while 1
            i=i+1;
            if (abs(rate)>0)
                % 현재 재생 시간과 소리에 맞춰 동영상의 다음 프레임을 가져옵니다.
                % tex는 Texture 핸들이거나, 아직 새 프레임이 준비되지 않았으면 0입니다.
                tex = Screen('GetMovieImage', win, movie, 1);
                tex2 = Screen('GetMovieImage', win, movie2, 1);
                
                % 유효한 Texture가 반환되었나요?
                if tex>0
                    % 새 Texture를 화면에 즉시 그립니다:
                    Screen('SelectStereoDrawBuffer', win, 0);
                    Screen('DrawTexture', win, tex, [], rect1);
                    % Texture를 해제합니다:
                    Screen('Close', tex);
                end;
                
                % 두 번째 Texture가 유효하게 반환되었나요?
                if tex2>0
                    % 새 Texture를 화면에 즉시 그립니다:
                    Screen('SelectStereoDrawBuffer', win, 1);
                    Screen('DrawTexture', win, tex2, [], rect2, angle, [], alpha);
                    % Texture를 해제합니다:
                    Screen('Close', tex2);
                end;
                
                % 갱신할 내용이 있으면 화면을 갱신합니다:
                if (tex>0 || tex2>0)
                    % clearmode=1을 사용해 Flip할 때 화면을 지우지 않습니다.
                    % 깜빡임을 피하기 위해 필요합니다...
                    Screen('Flip', win, 0, 0);
                end;
            end;
            
            % 중단 여부를 확인합니다:
            abortit=0;
            [keyIsDown,secs,keyCode]=KbCheck; %#ok<ASGLU>
            if (keyIsDown==1 && keyCode(esc))
                break;
            end;
            
            if (keyIsDown==1 && keyCode(space))
                % while 루프를 빠져나갑니다. 그러면 다음 동영상을 불러옵니다...
                KbReleaseWait;
                break;
            end;
            
            if (keyIsDown==1 && keyCode(right))
                angle = angle + 1;
            end;
            
            if (keyIsDown==1 && keyCode(left))
                angle = angle - 1;
            end;
            
            if (keyIsDown==1 && keyCode(up))
                alpha = alpha + 0.01;
                if alpha > 1
                    alpha = 1;
                end
            end;
            
            if (keyIsDown==1 && keyCode(down))
                alpha = alpha - 0.01;
                if alpha < 0
                    alpha = 0;
                end
            end;
            
            [x y] = GetMouse(win);
            rect2 = CenterRectOnPoint(rect2, x, y);
        end;
        
        rect2 = rect1;
        
        % 무한 재생 루프: 비디오 프레임을 가져와 표시합니다...
        while 1
            i=i+1;
            if (abs(rate)>0)
                % 현재 재생 시간과 소리에 맞춰 동영상의 다음 프레임을 가져옵니다.
                % tex는 Texture 핸들이거나, 아직 새 프레임이 준비되지 않았으면 0입니다.
                tex = Screen('GetMovieImage', win, movie, 1);
                tex2 = Screen('GetMovieImage', win, movie2, 1);
                
                Screen('BlendFunction', win, GL_ONE, GL_ZERO);
                Screen('DrawTexture', win, masktex, [], rect2);
                
                % 유효한 Texture가 반환되었나요?
                if tex>0
                    % 새 Texture를 화면에 즉시 그립니다:
                    Screen('BlendFunction', win, GL_DST_ALPHA, GL_ZERO);
                    Screen('DrawTexture', win, tex, [], rect1);
                    % Texture를 해제합니다:
                    Screen('Close', tex);
                end;
                
                % 두 번째 Texture가 유효하게 반환되었나요?
                if tex2>0
                    % 두 번째 tex를 첫 번째 tex 위에 덧그립니다:
                    Screen('BlendFunction', win, GL_ONE_MINUS_DST_ALPHA, GL_ONE);
                    Screen('DrawTexture', win, tex2, rect2, rect2);
                    % Texture를 해제합니다:
                    Screen('Close', tex2);
                end;
                
                % 갱신할 내용이 있으면 화면을 갱신합니다:
                if (tex>0 || tex2>0)
                    % clearmode=1을 사용해 Flip할 때 화면을 지우지 않습니다.
                    % 깜빡임을 피하기 위해 필요합니다...
                    Screen('Flip', win, 0, 0);
                end;
            end;
            
            % 중단 여부를 확인합니다:
            abortit=0;
            [keyIsDown,secs,keyCode]=KbCheck; %#ok<ASGLU>
            if (keyIsDown==1 && keyCode(esc))
                % 데모 중단 플래그를 설정합니다.
                abortit=2;
                break;
            end;
            
            if (keyIsDown==1 && keyCode(space))
                % while 루프를 빠져나갑니다. 그러면 다음 동영상을 불러옵니다...
                break;
            end;
            
            if (keyIsDown==1 && keyCode(right))
                angle = angle + 1;
            end;
            
            if (keyIsDown==1 && keyCode(left))
                angle = angle - 1;
            end;
            
            if (keyIsDown==1 && keyCode(up))
                alpha = alpha + 0.01;
                if alpha > 1
                    alpha = 1;
                end
            end;
            
            if (keyIsDown==1 && keyCode(down))
                alpha = alpha - 0.01;
                if alpha < 0
                    alpha = 0;
                end
            end;
            
            [x y] = GetMouse(win);
            rect2 = ClipRect(CenterRectOnPoint([0 0 401 401], x, y), scr_rect);
        end;
        
        Screen('Flip', win);
        Screen('Flip', win);
        
        KbReleaseWait;
        
        % 완료되었습니다. 재생을 멈춥니다:
        Screen('PlayMovie', movie, 0);
        Screen('PlayMovie', movie2, 0);
        
        % 동영상 객체를 닫습니다:
        Screen('CloseMovie', movie);
        Screen('CloseMovie', movie2);
    end;
    
    % 화면을 닫습니다.
    sca;
    
    % 완료.
    return;
catch %#ok<CTCH>
    % 오류 처리: 모든 창과 동영상을 닫고 사용 중인 자원을 모두 해제합니다.
    sca;
end;
