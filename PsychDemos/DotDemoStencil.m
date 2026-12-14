function DotDemoStencil(showSprites, waitframes)
%
% SCREEN('DrawDots') 하위 함수를 이용한 점 운동(dot motion) 데모
%
% 사용법: DotDemoStencil([showSprites = 0][, waitframes = 1]);
%
% 선택적 파라미터 'showSprites'를 0이 아닌 값으로 설정하면 점 대신 작은
% 웃는 얼굴(smiley) 텍스처를 그려 sprite 그리기를 보여 줍니다. 0으로 설정하거나
% 생략하면 점을 그립니다.
%
% 'waitframes'는 점 필드를 갱신하기 전에 각 이미지를 표시할 비디오 refresh
% 간격의 개수입니다. 생략하면 기본값은 1입니다.
%
% 아무 키나 마우스 버튼을 누르면 데모를 종료할 수 있습니다. 1000번 다시 그린
% 뒤에는 자동으로 종료됩니다.
%
% 데모 코드 상단에는 원하는 대로 조정하고 바꿀 수 있는 파라미터가 많이
% 있습니다.
%
%
% 참고: 일부 MacOS/X 버전은 운영체제 버그 때문에 점 그리기에 문제가 있습니다.
% 그런 시스템(예: NVidia Geforce-7xxx 하드웨어의 OS/X 10.6.3)을 사용 중이라면
% "help ScreenDrawDots"에서 우회 방법을 확인하십시오.
%

% Original author: Keith Schneider, 12/13/04

%HISTORY
%
% mm/dd/yy
%
% 12/13/04  kas     Wrote it.
% 1/11/05   awi     Merged into Psychtoolbox.org distribution.  
%                      -Changed name from "dot_demo" to "DotDemo" to match
%                      Psychtooblox conventions.
%                      -Changed calls to "Screen" from "SCREEN" to avoid
%                      case warning.
%                      -Added HISTORY section to comments.
% 1/13/05   awi     Merged in Mario Kleiner's modifications to agree with  
%                   his changes to Screen 'DrawDots' and also time performance:
%                      -Increases number of dots (ndots) by 10x
%                      -Decreases width dot (dot_w) from 0.3 to 0.1
%                      -Changed the 'OpenWindow' call to specify double
%                       buffers for onscreen window and 32-bit depth
%                      -Transpose second argument to Screen 'DrawDots'.
%                       Mario interchanged x&y matrix axes in this 'DrawDots'
%                       argument because it allows a direct copy from a MATLAB matrix
%                       into an OpenGL structure, without memory reordering, which 
%                       is slow.  This is controversial because the Psychtoolbox
%                       uniformly interprets matrix M axis (rows) as screen Y axis and
%                       matrix N (columns) as screen N axis.  This change breaks that 
%                       convention. 
%                      -Add calls to GetSeccs to time performance.                                  
% 3/22/05   mk      Added code to show how to specify different color and
%                   size for each single dot.
% 4/23/05   mk      Add call to Screen('BlendFunction') to reenable
%                   point-smoothing.
% 4/23/05   fwc     changed color and size specifications to use 'rand',
%                   rather than 'random'
%                   differentsizes is now max size value for random size
%                   assigment. Decrease nr of dots when differentsizes>0
%                   added option to break out of loop by pressing key or
%                   mouse button.
%                   Will now default to max of screens rather than main
%                   screen.
% 5/31/05   mk      Some modifications to use new Flip command...
% 4/18/10   mk      Add support for demo'ing PsychDrawSprites2D() command.

AssertOpenGL;

if nargin < 1
    showSprites = [];
end

if isempty(showSprites)
    showSprites = 0;
end

if nargin < 2
    waitframes = [];
end

if isempty(waitframes)
    waitframes = 1;
end

try

    % ------------------------
    % 점 필드 파라미터 설정
    % ------------------------

    nframes     = 1000; % 루프에서 실행할 애니메이션 프레임 수
    mon_width   = 39;   % 화면에서 볼 수 있는 가로 크기 (cm)
    v_dist      = 60;   % 시청 거리 (cm)
    dot_speed   = 7;    % 점 속도 (deg/sec)
    ndots       = 2000; % 점의 개수
    max_d       = 15;   % 원환(annulus)의 최대 반지름 (도)
    min_d       = 1;    % 최소 반지름
    dot_w       = 0.1;  % 점의 너비 (deg)
    fix_r       = 0.15; % 주시점(fixation point)의 반지름 (deg)
    f_kill      = 0.05; % 프레임마다 사라지게 할 점의 비율 (limited lifetime)    
    differentcolors =0; % 1이면 점마다 다른 색을 사용하고, 0이면 공통 흰색을 사용합니다.
    differentsizes = 2; % 1 이상이면 점마다 다른 크기를 사용하고, 0이면 공통 크기를 사용합니다.
    %waitframes = 1;     % waitframes번째 모니터 refresh마다 새 점 이미지를 표시합니다.
    
    if differentsizes>0  % 큰 점을 그리는 것은 조금 느립니다
        ndots=round(ndots/5);
    end
    
    % ---------------
    % 화면 열기
    % ---------------

    doublebuffer=1
    screens=Screen('Screens');
    screenNumber=max(screens);
    InitializeMatlabOpenGL(0,0);
    
    % [w, rect] = Screen('OpenWindow', screenNumber, 0,[1,1,801,601],[], doublebuffer+1);
    [w, rect] = Screen('OpenWindow', screenNumber, 0,[], 32, doublebuffer+1);
    
    % 이 줄들의 주석을 해제하고 ATI Radeon X1000 이상을 사용하는 OS/X 또는
    % Linux 시스템에 Psychtoolbox 커널 드라이버가 로드되어 있다면 색상 채널당
    % 10 bit framebuffer를 사용할 수 있습니다...
    %PsychImaging('PrepareConfiguration');
    %PsychImaging('AddTask', 'General', 'FloatingPoint16Bit');
    %PsychImaging('AddTask', 'General', 'EnableNative10BitFramebuffer');
    %[w, rect] = PsychImaging('OpenWindow', screenNumber, 0,[], [], doublebuffer+1);

    % 올바른 blend-function으로 alpha blending을 활성화합니다.
    % 부드러운 점을 그리려면 필요합니다:
    Screen('BlendFunction', w, GL_SRC_ALPHA, GL_ONE_MINUS_SRC_ALPHA);
    [center(1), center(2)] = RectCenter(rect);
    fps=Screen('FrameRate',w);      % 초당 프레임 수
    ifi=Screen('GetFlipInterval', w);
    if fps==0
       fps=1/ifi;
    end;
    
    black = BlackIndex(w);
    white = WhiteIndex(w);
    HideCursor;	% 마우스 커서를 숨깁니다
    Priority(MaxPriority(w));
    
    % 첫 Flip을 수행합니다...
    vbl=Screen('Flip', w);
    
    % ---------------------------------------
    % 점 위치와 속도 초기화
    % ---------------------------------------

    ppd = pi * (rect(3)-rect(1)) / atan(mon_width/v_dist/2) / 360;    % 도당 픽셀 수(pixels per degree)
    pfs = dot_speed * ppd / fps;                            % 점 속도 (pixels/frame)
    s = dot_w * ppd;                                        % 점 크기 (pixels)
    fix_cord = [center-fix_r*ppd center+fix_r*ppd];

    rmax = max_d * ppd;	% 원환의 최대 반지름 (중심에서 픽셀 단위)
    rmin = min_d * ppd; % 최소
    r = rmax * sqrt(rand(ndots,1));	% r
    r(r<rmin) = rmin;
    t = 2*pi*rand(ndots,1);                     % 세타 극좌표
    cs = [cos(t), sin(t)];
    xy = [r r] .* cs;   % 중심에서 픽셀 단위로 나타낸 직교 좌표계의 점 위치

    mdir = 2 * floor(rand(ndots,1)+0.5) - 1;    % 각 점의 운동 방향 (안쪽 또는 바깥쪽)
    dr = pfs * mdir;                            % 프레임당 반지름 변화량 (pixels)
    dxdy = [dr dr] .* cs;                       % 프레임당 x, y 변화량 (pixels)

    % 요청한 경우, 점마다 다른 색을 가진 벡터를 만듭니다:
    if (differentcolors==1)
        colvect = uint8(round(rand(3,ndots)*255));
    else
        colvect=white;
    end;
    
    % 요청한 경우, 점마다 다른 크기를 가진 벡터를 만듭니다:
    if (differentsizes>0)
        s=(1+rand(1, ndots)*(differentsizes-1))*s;        
    end

    % 점 크기를 그래픽 하드웨어가 지원하는 범위로 제한합니다:
    [minsmooth,maxsmooth] = Screen('DrawDots', w)
    s = min(max(s, minsmooth), maxsmooth);

    buttons=0;

    % 점 대신 텍스처가 입혀진 sprite를 보여 드릴까요?
    if showSprites
        % 오프스크린 창으로 작은 텍스처를 만듭니다. 크기는 30 x 30
        % 픽셀이고, 배경색은 검은색이며 투명합니다:
        tex = Screen('OpenOffScreenWindow', w, [0,0,0,0], [0 0 30 30]);
        % 창에 작은 흰색 웃는 얼굴을 그립니다. 그리는 동안 'colvect'가
        % 흰색을 변조하므로 흰색은 사실상 자리 표시자(placeholder)일 뿐입니다:
        Screen('TextSize', tex, 24);
        Screen('DrawText', tex, ':)', 0, 0, 255);
        
        % 시각적으로 어수선해지지 않도록 조금 줄입니다:
        s = s * 0.2;

        % "수직" 웃는 얼굴을 중심으로 +/- 30도 범위의 무작위 회전 각도를
        % 정의합니다:
        angles = (rand(1, ndots) - 0.5) * 60 + 90;
    end
    
    % --------------
    % 애니메이션 루프
    % --------------    
    for i = 1:nframes
        if (i>1)
            Screen('FillOval', w, uint8(white), fix_cord);	% 고정점을 그립니다 (Flip이 지웁니다)
            
            glEnable(GL.STENCIL_TEST);
            glStencilFunc(GL.ALWAYS, 0, 255);
            glStencilOp(GL.KEEP, GL.KEEP, GL.INCR);
            
            if showSprites
                % 점 대신 작은 "sprite 텍스처"를 그립니다:
                PsychDrawSprites2D(w, tex, xymatrix, s, angles, colvect, center, 1);  % unfiltered sprite를 그리려면 1을 0으로 바꿉니다.
            else
                % 점을 그립니다:
                Screen('DrawDots', w, xymatrix, s, colvect, center,1);  % 사각 점을 그리려면 1을 0으로 바꿉니다
            end
            Screen('FillRect', w, [255 255 0], InsetRect(rect, 400, 400));

            glStencilFunc(GL.LESS, 1, 255);
            glStencilOp(GL.ZERO, GL.ZERO, GL.ZERO);
            Screen('FillRect', w, [255 0 0], InsetRect(rect, 1, 1));
            glStencilFunc(GL.ALWAYS, 0, 255);
            glDisable(GL.STENCIL_TEST);
            
            Screen('DrawingFinished', w); % Screen('Flip') 전에 더 이상 그리기 명령이 없다고 PTB에 알립니다
        end;
        
        [mx, my, buttons]=GetMouse(screenNumber);
        if KbCheck || any(buttons) % 루프를 빠져나옵니다
            break;
        end;
        
        xy = xy + dxdy;						% 점을 이동합니다
        r = r + dr;							% 극좌표도 함께 갱신합니다

        % 어떤 점이 원환의 경계를 벗어났는지 확인합니다

        r_out = find(r > rmax | r < rmin | rand(ndots,1) < f_kill);	% 위치를 새로 지정할 점
        nout = length(r_out);

        if nout

            % 새 좌표를 선택합니다

            r(r_out) = rmax * sqrt(rand(nout,1));
            r(r<rmin) = rmin;
            t(r_out) = 2*pi*(rand(nout,1));

            % 이제 극좌표를 직교 좌표로 변환합니다

            cs(r_out,:) = [cos(t(r_out)), sin(t(r_out))];
            xy(r_out,:) = [r(r_out) r(r_out)] .* cs(r_out,:);

            % 새 직교 좌표계 속도를 계산합니다

            dxdy(r_out,:) = [dr(r_out) dr(r_out)] .* cs(r_out,:);
        end;
        xymatrix = transpose(xy);
        
        if (doublebuffer==1)
            vbl=Screen('Flip', w, vbl + (waitframes-0.5)*ifi);
         end;
         %pause(0.001);
         %pause;
    end;
    Priority(0);
    ShowCursor
    sca;
catch
    Priority(0);
    ShowCursor
    sca;
end
