function DetectionRTInVideoDemo(moviename, timeOfEvent, trials)
%
% DetectionRTInVideoDemo(moviename, timeOfEvent, trials)
%
% 동영상 파일에서 특정 시점에 고정된(time-locked) 이벤트를 감지하는 반응
% 시간(reaction time)을 수집하는 방법을 보여주는 데모입니다.
%
% 매개변수:
% moviename - 사용할 동영상 파일 이름. 지정하지 않으면 PTB에 포함된
% DualDiscs 충돌 동영상을 사용합니다.
%
% timeOfEvent - 피험자가 감지해야 하는 고정 시점 이벤트가 일어나는
% 시간(초)입니다. 기본값은 DualDiscs 충돌이 일어나는(contact) 시간입니다.
%
% trials - 실행할 시행 수. 기본값은 10회 또는 ESC 키를 누를 때까지입니다.
%
% 데모 동작 방식: 소스 코드를 읽어 보세요. 잘 문서화되어 있습니다 ;-)
% 이 데모는 소리가 있는 동영상(영상과 동기화해 재생해야 하는)이나
% 메모리에 다 들어가지 않거나 메모리에 굳이 올리고 싶지 않은 긴 동영상에
% 적합한 최적의 방법을 보여줍니다.
%
% 자동으로 동기화된 오디오-비디오 재생을 사용합니다. 중심이 되는
% while 루프는 표시할 새 프레임이 도착했는지 확인하고, 표시할 시각이 되면
% 화면에 표시합니다. 또한 피험자의 키 입력 반응을 등록하고 필요한
% 기록과 정상 여부 확인을 모두 처리합니다.
%
% 대안으로 동영상 전체를 Texture로 미리 불러오는 방법도 있습니다.
% 시행을 시작하기 전에 동영상 전체를 PTB Texture로 읽어 들인 뒤 MovieDemo처럼
% Texture를 연달아 표시합니다. 이 방법의 장점은 표시 타이밍과 표시 순서를
% 정확히 제어할 수 있다는 것입니다. 원하는 순서로, 원하는 속도(하드웨어가
% 허용하는 범위 내에서)로 프레임을 보여줄 수 있습니다. 단점은 동영상 전체를
% 불러오는 데 시행 준비 시간이 더 오래 걸리고, 메모리 사용량이 더 많으며
% (현재 프레임 하나만이 아니라 n개 프레임을 모두 메모리에 유지), 영상과
% 소리를 동기화해 재생할 수 없다는 것입니다.
%

% History:
% 12/19/05  mk  Wrote it.
% 02/03/06  mk  Adapted for use on Windows.
% 03/11/12  mk  Cleanup.
% 06/17/13  mk  Cleanup.

if nargin < 1
    % 기본 동영상은 PTB에 들어 있는 디스크 충돌 동영상입니다:
    moviename = [ PsychtoolboxRoot 'PsychDemos/MovieDemos/DualDiscs.mov' ];
end;

if nargin < 2
    timeOfEvent = 1.16;
end;

if nargin < 3
    trials = 10;
end;

fprintf('Loading probe movie %s ...\n', moviename);
fprintf('Time locked probe event will happen at time %f secs after start of movie.\n', timeOfEvent);
fprintf('Will run %i trials or until ESCape key is pressed.\n', trials);

% KbName을 통합 모드로 전환합니다. 모든 플랫폼에서 OS-X 플랫폼의 키 이름을
% 사용하므로 이 스크립트를 여러 플랫폼에서 이식성 있게 쓸 수 있습니다:
KbName('UnifyKeyNames');

% ESCAPE 키와 Space 키의 keycode를 조회합니다:
esc=KbName('ESCAPE');
space=KbName('space');

try
    % 자식 프로세스 보호: OSX / OpenGL Psychtoolbox에서 실행 중인지 확인합니다.
    % 그렇지 않으면 중단합니다:
    AssertOpenGL;
    
    % 배경색은 회색으로 합니다:
    background=[128, 128, 128];
    
    % 온스크린 창을 엽니다. 다중 디스플레이 환경에서는 번호가 가장 큰
    % 디스플레이를 사용합니다:
    screen=max(Screen('Screens'));
    
    % 배경색을 'background'로 지정해 화면을 엽니다:
    win = Screen('OpenWindow', screen, background);
    
    % 마우스 커서를 숨깁니다:
    HideCursor;
    
    % 안내 문구를 표시합니다...
    tsize=30;
    Screen('TextSize', win, tsize);
    [x, y]=Screen('DrawText', win, 'Collision detection fake experiment.',40, 100); %#ok<*ASGLU>
    [x, y]=Screen('DrawText', win, 'Press ESC-ape key to abort anytime.', 40, y + 10 + tsize);
    [x, y]=Screen('DrawText', win, 'Press SPACE key when you see the discs colliding', 40, y + 10 + tsize);
    Screen('DrawText', win, 'Press any key to start the experiment...', 40, y + 10 + tsize);
    
    % Flip해서 회색 화면을 표시합니다:
    Screen('Flip',win);
    
    % 키를 누른 뒤 떼기를 기다립니다...
    KbStrokeWait;
    
    % 지워진 화면을 표시합니다...
    Screen('Flip',win);
    
    % 1초 기다립니다...
    WaitSecs(1);
    
    % 메인 시행 루프: 'trials'번 시행을 실행합니다...
    for i=1:trials
        % 동영상 파일을 열고 길이, 프레임레이트, 비디오 프레임의 가로/세로 크기
        % 같은 정보를 조회합니다. 동영상의 전체 프레임 수를 조회할 수도 있지만
        % 'framecount'를 계산하는 데 시간이 오래 걸리므로 필요하지 않으면
        % 이 속성은 조회하지 마세요!
        [movie movieduration fps] = Screen('OpenMovie', win, moviename);
        
        % framecount는 직접 조회하지 않고 대신 추정합니다. 더 빠릅니다:
        framecount = movieduration * fps;
        
        % 동영상 재생을 시작합니다:
        % 'movie'를 재생 속도(playbackrate) = 1(정상 속도 정방향)로,
        % 한 번만(loopflag = 0) 재생하고, 오디오 트랙은 음량
        % 1.0 == 100%로 재생합니다.
        Screen('PlayMovie', movie, 1, 0, 1.0);
        
        % 비디오 재생 및 키 입력 반응 시간(RT) 수집 루프:
        % 피험자가 동영상에서 이벤트를 감지했다고 키를 눌러 반응할 때까지,
        % 또는 동영상의 끝에 도달할 때까지 이 루프를 반복합니다.
        movietexture=0;     % 현재 동영상 프레임의 Texture 핸들.
        reactiontime=-1;    % 반응 시간을 저장할 변수.
        lastpts=0;          % 마지막 프레임의 제시 타임스탬프(Presentation timestamp).
        onsettime=-1;       % 이벤트가 피험자에게 표시된 실제 시각(Realtime).
        rejecttrial=0;      % 유효하지 않은 시행을 거부할 때 1로 설정하는 플래그.
        
        while(movietexture>=0 && reactiontime==-1)
            % 표시할 새 동영상 프레임이 준비되었는지 확인합니다. 이 호출은 새
            % 프레임의 도착을 폴링합니다. 새 프레임이 준비되면 비디오 프레임을
            % Psychtoolbox Texture 이미지로 변환하고 'movietexture'에 핸들을
            % 반환합니다. 'pts'에는 이른바 제시 타임스탬프(presentation
            % timestamp)가 들어 있습니다. 즉, 이 비디오 프레임이 화면에
            % 표시되어야 할 시각(동영상 시작 이후 초 단위)입니다. Texture의
            % 도착은 오디오 트랙과 실제 시간(real-world time)에 자동으로
            % 동기화됩니다. 비디오 표시 루프가 시간의 흐름과 사운드트랙을
            % 따라가지 못하면 엔진이 프레임을 자동으로 건너뛰거나 버려서
            % 영상과 오디오가 최대한 동기화된 상태를 유지합니다. 새 Texture의
            % pts가 'timeOfEvent'보다 크다면, 그 Texture를 그리고 'Flip'하는
            % 순간 시각 목표 이벤트가 표시된다는 것을 알 수 있습니다.
            % 아직 표시할 새 비디오 Texture가 없으면 이 함수는 Texture 핸들
            % 0을 반환해 이를 알립니다. 동영상의 끝에 도달해 더 이상 새
            % Texture가 나오지 않으면 재생 종료를 뜻하는 핸들 -1을 반환합니다.
            
            % 플래그 0은 새 프레임의 도착을 기다리지 않고, 준비된 프레임이
            % 없으면 'movietexture'로 0 또는 -1을 바로 반환하라는 뜻입니다.
            [movietexture pts] = Screen('GetMovieImage', win, movie, 0);
            
            % 유효한 Texture인가요?
            if (movietexture>0)
                % 예. Texture를 백버퍼(backbuffer)에 그립니다:
                Screen('DrawTexture', win, movietexture);
                
                % 다음 retrace에 이미지를 표시하도록 화면을 Flip합니다:
                % vbl에는 이미지가 화면에 나타난 정확한 시스템 시각이 담깁니다.
                % 이 값은 밀리초 이하(sub-millisecond) 수준의 정확도를
                % 가져야 합니다.
                vbl=Screen('Flip', win);
                % 기다리던 이벤트 비디오 프레임인가요?
                if (onsettime==-1 && pts >= timeOfEvent)
                    % 예. pts 타임스탬프가 timeOfEvent와 같거나 큰 첫
                    % 프레임이므로 'vbl'이 이벤트가 피험자에게 제시된 정확한
                    % 시각입니다. 이를 onsettime으로 정의합니다:
                    onsettime = vbl;
                    
                    % 현재 pts를 이전 값과 비교해 이 중요한 시점에서 동영상
                    % 디코더가 프레임을 건너뛰었는지 확인합니다. 프레임을
                    % 건너뛰었다면 이 시행은 무효입니다.
                    if (pts - lastpts > 1.5*(1/fps))
                        % '건너뜀 없음'을 가정한 기대 차이의 1.5배보다
                        % 마지막 프레임과의 차이가 큽니다. 잘못된 순간에
                        % 프레임을 건너뛰었습니다!
                        rejecttrial=1;
                    end;
                end;
                
                % 프레임 건너뜀 여부를 확인하기 위해 프레임의 pts를 기록합니다:
                lastpts=pts;
                
                % 더 이상 필요 없으므로 Texture를 삭제합니다:
                Screen('Close', movietexture);
                movietexture=0;
            end;
            
            % 그리기가 끝났습니다. 피험자의 반응을 확인하려고 키보드를 확인합니다:
            [keyIsDown, secs, keyCode]=KbCheck;
            if (keyIsDown==1)
                % 중단이 요청되었나요?
                if keyCode(esc)
                    % 중단을 알리는 값입니다:
                    rejecttrial=-1;
                    % 표시 루프를 빠져나갑니다:
                    break;
                end;
                
                % 이벤트를 감지했다는 표시로 Space 키가 눌렸나요?
                if keyCode(space)
                    % 반응이 너무 이릅니다(이벤트가 일어나기 전인가요?):
                    if (onsettime==-1)
                        % 이 시행을 거부합니다:
                        rejecttrial=2;
                    else
                        % 유효한 반응입니다. 'secs'와 'onsettime'의 차이가
                        % 반응 시간입니다:
                        reactiontime=secs - onsettime;
                    end;
                end;
                
            end;
        end; % ...표시 루프 끝...
        
        % 아직 멈추지 않았다면 동영상 재생을 중지합니다. 재생 속도를 0으로
        % 지정해 중지하며, 이 호출은 오디오, 비디오, 실제 시간을 동기화하기
        % 위해 버려야 했던 프레임 수도 반환합니다.
        droppedcount = Screen('PlayMovie', movie, 0, 0, 0);
        if (droppedcount > 0.2*framecount)
            % 전체 프레임의 20% 이상이 건너뛰어졌다고요?!? 재생에 문제가
            % 있습니다. 이 시행을 거부합니다...
            rejecttrial=4;
        end;
        
        % 동영상 파일을 닫습니다.
        Screen('CloseMovie', movie);
        
        % 중단되었는지 확인합니다.
        if (rejecttrial==-1)
            % 시행 루프를 빠져나갑니다
            break;
        end;
        
        if (reactiontime==-1 && rejecttrial==0)
            rejecttrial=3;
        end;
        
        % 시행이 유효했다면 시행 결과를 출력합니다:
        if (rejecttrial==0)
            fprintf('Trial %i valid: Reaction time was %f msecs.\n', i, 1000 * reactiontime);
        end;
        
        if (rejecttrial==1)
            fprintf('Trial %i rejected due to skip in video playback at time of event.\n', i);
        end;
        
        if (rejecttrial==2)
            fprintf('Trial %i rejected. False detection by subject.\n', i);
        end;
        
        if (rejecttrial==3)
            fprintf('Trial %i rejected. No detection by subject. Asleep?!?\n', i);
        end;
        
        if (rejecttrial==4)
            fprintf('Trial %i rejected. Way too many skips in movie playback!!!\n', i);
        end;
        
        % 피험자가 키를 뗄 때까지 기다립니다:
        KbReleaseWait;
        
    end; % 시행 종료. 다음 시행으로...
    
    % 실험 종료. 온스크린 창을 닫고 마칩니다.
    ShowCursor;
    sca;
    fprintf('Done. Bye!\n');
    return;
catch %#ok<CTCH>
    % 오류 처리: 모든 창과 동영상을 닫고 모든 리소스를 해제합니다.
    sca;
    psychrethrow(psychlasterror);
end;
