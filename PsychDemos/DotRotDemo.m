function DotRotDemo
% SCREEN('DrawDots') 함수를 사용한 점 운동 데모입니다. 점 회전
% 패턴을 보여줍니다.
% author: Keith Schneider, 12/13/04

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
% 5/21/10   kas     Added rot_flag for rotational motion

AssertOpenGL;

try
    
    % ------------------------
    % 점 필드 파라미터 설정
    % ------------------------
    
    nframes     = 1000; % 루프에서 사용할 애니메이션 프레임 수
    mon_width   = 39;   % 화면의 가로 크기(cm)
    v_dist      = 60;   % 시청 거리(cm)
    dot_speed   = 7;    % 점 속도(deg/sec)
    ndots       = 2000; % 점 개수
    max_d       = 15;   % 고리(annulus)의 최대 반지름(도)
    min_d       = 1;    % 최소
    dot_w       = 0.1;  % 점의 너비(도)
    fix_r       = 0.15; % 응시점 반지름(도)
    f_kill      = 0.05; % 매 프레임 제거할 점의 비율(제한된 수명)
    differentcolors =1; % 각 점에 다른 색을 쓰려면 == 1. 공통 색 흰색을 쓰려면 == 0.
    differentsizes = 2; % 각 점에 다른 크기를 쓰려면 >= 1. 하나의 공통 크기를 쓰려면 == 0.
    waitframes  = 1;    % waitframes번째 모니터 리프레시마다 새 점 이미지를 표시.
    rot_flag    = 1;    % 회전 운동 여부?    
    
    if differentsizes>0  % 큰 점을 그리면 조금 느림
        ndots=round(ndots/5);
    end
    
    % ---------------
    % 화면 열기
    % ---------------
    
    doublebuffer=1
    screens=Screen('Screens');
    screenNumber=max(screens);
    
    % [w, rect] = Screen('OpenWindow', screenNumber, 0,[1,1,801,601],[], doublebuffer+1);
    [w, rect] = Screen('OpenWindow', screenNumber, 0,[], 32, doublebuffer+1);
    
    % 이 줄들의 주석을 해제하고 OS/X 또는 Linux에서 ATI Radeon X1000 이상과
    % 함께 Psychtoolbox 커널 드라이버가 로드되어 있다면 아마 채널당 10비트
    % 프레임버퍼를 누릴 수 있을 것입니다...
    %PsychImaging('PrepareConfiguration');
    %PsychImaging('AddTask', 'General', 'FloatingPoint16Bit');
    %PsychImaging('AddTask', 'General', 'EnableNative10BitFramebuffer');
    %[w, rect] = PsychImaging('OpenWindow', screenNumber, 0,[], [], doublebuffer+1);
    
    % 부드러운 점을 그리기 위해 필요한, 올바른 blend-function으로 alpha blending을
    % 활성화:
    Screen('BlendFunction', w, GL_SRC_ALPHA, GL_ONE_MINUS_SRC_ALPHA);
    [center(1), center(2)] = RectCenter(rect);
    fps=Screen('FrameRate',w);      % 초당 프레임 수
    ifi=Screen('GetFlipInterval', w);
    if fps==0
        fps=1/ifi;
    end;
    
    black = BlackIndex(w);
    white = WhiteIndex(w);
    HideCursor;	% 마우스 커서 숨기기
    Priority(MaxPriority(w));
    
    % 초기 Flip 수행...
    vbl=Screen('Flip', w);
    
    % ---------------------------------------
    % 점 위치와 속도 초기화
    % ---------------------------------------
    
    ppd = pi * (rect(3)-rect(1)) / atan(mon_width/v_dist/2) / 360;    % 도당 픽셀 수
    pfs = dot_speed * ppd / fps;                            % 점 속도(픽셀/프레임)
    s = dot_w * ppd;                                        % 점 크기(픽셀)
    fix_cord = [center-fix_r*ppd center+fix_r*ppd];
    
    rmax = max_d * ppd;	% 고리(annulus)의 최대 반지름(중심으로부터 픽셀)
    rmin = min_d * ppd; % 최소
    r = rmax * sqrt(rand(ndots,1));	% r
    r(r<rmin) = rmin;
    t = 2*pi*rand(ndots,1);                     % 극좌표 theta
    cs = [cos(t), sin(t)];
    xy = [r r] .* cs;   % 데카르트 좌표계의 점 위치(중심으로부터 픽셀)
    
    mdir = 2 * floor(rand(ndots,1)+0.5) - 1;    % 각 점의 운동 방향(안쪽 또는 바깥쪽)
    
    if rot_flag
        dt = pfs * mdir ./ r;                       % 프레임당 theta 변화량(라디안)
    else
        dr = pfs * mdir;                            % 프레임당 반지름 변화량(픽셀)
        dxdy = [dr dr] .* cs;                       % 프레임당 x, y 변화량(픽셀)
    end
    
    % 요청한 경우 각 점마다 다른 색을 가진 벡터 생성:
    if (differentcolors==1)
        colvect = uint8(round(rand(3,ndots)*255));
    else
        colvect=white;
    end;
    
    % 요청한 경우 각 점마다 다른 점 크기를 가진 벡터 생성:
    if (differentsizes>0)
        s=(1+rand(1, ndots)*(differentsizes-1))*s;
    end

    % 점 크기를 그래픽 하드웨어가 지원하는 범위로 제한:
    [minsmooth,maxsmooth] = Screen('DrawDots', w)
    s = min(max(s, minsmooth), maxsmooth);

    buttons=0;
    
    % --------------
    % 애니메이션 루프
    % --------------
    for i = 1:nframes
        if (i>1)
            Screen('FillOval', w, uint8(white), fix_cord);	% 응시점 그리기(Flip이 지워 버림)
            Screen('DrawDots', w, xymatrix, s, colvect, center,1);  % 네모 점을 그리려면 1을 0으로 변경
            Screen('DrawingFinished', w); % Screen('Flip') 전에 더 이상 그리기 명령이 없음을 PTB에 알림
        end;
        
        [mx, my, buttons]=GetMouse(screenNumber);
        if KbCheck || any(buttons) % 루프에서 빠져나오기
            break;
        end;
        
        if rot_flag
            t = t + dt;                         % theta 갱신
            xy = [r r] .* [cos(t), sin(t)];     % 새 위치 계산
        else
            xy = xy + dxdy;						% 점 이동
            r = r + dr;							% 극좌표도 갱신
        end
        
        % 어떤 점들이 고리 경계를 벗어났는지 확인
        
        r_out = find(r > rmax | r < rmin | rand(ndots,1) < f_kill);	% 재배치할 점
        nout = length(r_out);
        
        if nout
            
            % 새 좌표 선택
            
            r(r_out) = rmax * sqrt(rand(nout,1));
            r(r<rmin) = rmin;
            t(r_out) = 2*pi*(rand(nout,1));
            
            % 이제 극좌표를 데카르트 좌표로 변환
            
            cs(r_out,:) = [cos(t(r_out)), sin(t(r_out))];
            xy(r_out,:) = [r(r_out) r(r_out)] .* cs(r_out,:);
            
            % 새 데카르트 속도 계산
            
            if rot_flag
                dt(r_out) = pfs * mdir(r_out) ./ r(r_out);
            else
                dxdy(r_out,:) = [dr(r_out) dr(r_out)] .* cs(r_out,:);
            end
            
        end;
        xymatrix = transpose(xy);
        
        if (doublebuffer==1)
            vbl=Screen('Flip', w, vbl + (waitframes-0.5)*ifi);
        end;
    end;
    Priority(0);
    ShowCursor
    sca;
catch
    Priority(0);
    ShowCursor
    sca;
end
