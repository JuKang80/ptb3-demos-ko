function LinesDemo
% SCREEN('DrawLines') 하위 함수를 사용한 선 운동(line motion) 데모입니다.
% 원래 Keith Schneider가 12/13/04에 작성한 DotDemo에서 파생되었습니다.
%
% 주의: 이 데모는 시작하기 위한 빠르고 즉흥적인(quick & dirty) 예제일 뿐입니다.
% 어떻게 하면 안 되는지 보여 주는 비효율적인 기법이 많이 들어 있습니다!!!

%HISTORY
%
% mm/dd/yy
% 12/03/06 Derived it from DotDemo. (MK)
% 12/15/15 Query and obey gpu line width limits. (MK)

AssertOpenGL;

try

    % ------------------------
    % 선 운동장(line field) 파라미터 설정
    % ------------------------

    nframes     = 1000; % 루프에서 실행할 애니메이션 프레임 수
    mon_width   = 39;   % 화면에서 볼 수 있는 가로 길이(cm)
    v_dist      = 60;   % 시청 거리(cm)
    dot_speed   = 2;    % 선 속도(deg/sec)
    ndots       = 2000; % 선의 개수
    max_d       = 15;   % 고리(annulus)의 최대 반지름(도)
    min_d       = 1;    % 최소 반지름(도)
    dot_w       = 0.1;  % 선의 두께(도)
    fix_r       = 0.15; % 응시점(fixation point)의 반지름(도)
    f_kill      = 0.01; % 프레임마다 소멸시킬 선의 비율(수명 제한)
    differentcolors =1; % 1이면 점마다 다른 색을 사용하고, 0이면 공통 색인 흰색을 사용합니다.
    differentsizes = 0; % 1 이상이면 점마다 다른 크기를 사용하고, 0이면 하나의 공통 크기를 사용합니다.
    waitframes = 1;     % waitframes번째 모니터 갱신마다 새 선 이미지를 표시합니다.

    if differentsizes>0  % 큰 선을 그리면 조금 더 느립니다
        ndots=round(ndots/5);
    end

    % ---------------
    % 화면 열기
    % ---------------

    screens=Screen('Screens');
    screenNumber=max(screens);

    PsychImaging('PrepareConfiguration');
    %PsychImaging('AddTask', 'General', 'UseRetinaResolution');
    %PsychImaging('AddTask', 'General', 'UseVulkanDisplay');
    % 최소한의 멀티샘플 안티앨리어싱(1x MSAA)을 요청합니다. AMD 그래픽에서
    % 선 품질 향상에 도움이 되기도 합니다:
    [w, rect] = PsychImaging('OpenWindow', screenNumber, 0, [], [], [], [], 1);

    % 적절한 블렌드 함수로 Alpha 블렌딩을 활성화합니다. 부드러운 점을
    % 그리는 데 필요합니다:
    Screen('BlendFunction', w, GL_SRC_ALPHA, GL_ONE_MINUS_SRC_ALPHA);
    [center(1), center(2)] = RectCenter(rect);
    fps=Screen('FrameRate',w);      % 초당 프레임 수(fps)
    ifi=Screen('GetFlipInterval', w);
    if fps==0
        fps=1/ifi;
    end;

    white = WhiteIndex(w);
    HideCursor; % 마우스 커서를 숨깁니다

    % 초기 Flip 수행...
    vbl=Screen('Flip', w);

    % ---------------------------------------
    % 선의 위치와 속도 초기화
    % ---------------------------------------

    ppd = pi * (rect(3)-rect(1)) / atan(mon_width/v_dist/2) / 360;    % 시각(degree)당 픽셀 수
    pfs = dot_speed * ppd / fps;                            % 선 속도(픽셀/프레임)
    s = dot_w * ppd;                                        % 선 크기(픽셀)
    fix_cord = [center-fix_r*ppd center+fix_r*ppd];

    rmax = max_d * ppd; % 고리(annulus)의 최대 반지름(중심에서 픽셀 단위)
    rmin = min_d * ppd; % 최소 반지름(중심에서 픽셀 단위)
    r = rmax * sqrt(rand(ndots,1)); % 반지름 r
    r(r<rmin) = rmin;
    t = 2*pi*rand(ndots,1);                     % 극좌표 각도 theta
    cs = [cos(t), sin(t)];
    xy = [r r] .* cs;   % 직교좌표계에서의 선 위치(중심에서 픽셀 단위)

    mdir = 2 * floor(rand(ndots,1)+0.5) - 1;    % 각 선의 운동 방향(안쪽 또는 바깥쪽)
    dr = pfs * mdir;                            % 프레임당 반지름 변화량(픽셀)
    dxdy = [dr dr] .* cs;                       % 프레임당 x, y 변화량(픽셀)

    % 요청한 경우, 선마다 다른 색을 가진 벡터를 만듭니다:
    if (differentcolors==1)
        colvect = uint8(round(rand(3,ndots*2)*255));
    else
        colvect=white;
    end;

    % 요청한 경우, 선마다 다른 점 크기를 가진 벡터를 만듭니다:
    if (differentsizes>0)
        s=(1+rand(1, ndots)*(differentsizes-1))*s;
    end;

    % 선 두께를 그래픽 하드웨어가 지원하는 범위로 제한합니다:
    [minsmooth,maxsmooth] = Screen('DrawLines', w)
    s = min(max(s, minsmooth), maxsmooth);

    xymatrix=zeros(2, ndots*2);

    % --------------
    % 애니메이션 루프
    % --------------
    for i = 1:nframes
        if (i>1)
            Screen('FillOval', w, uint8(white), fix_cord);  % 응시점 그리기(Flip 시 지워짐)
            Screen('DrawLines', w, xymatrix, s, colvect, center,1);  % 안티앨리어싱 없는 선을 그리려면 1을 0으로 바꾸세요.
            Screen('DrawingFinished', w); % Screen('Flip') 전에 더 이상 그리기 명령이 없음을 PTB에 알립니다
        end;

        if KbCheck % 루프를 빠져나갑니다
            break;
        end;

        oldxy = xy - 15*dxdy;
        xy = xy + dxdy; % 선을 이동합니다
        r = r + dr; % 극좌표도 갱신합니다

        % 어떤 선이 고리(annulus) 경계를 벗어났는지 확인합니다
        r_out = find(r > rmax | r < rmin | rand(ndots,1) < f_kill); % 위치를 다시 잡을 선
        nout = length(r_out);

        if nout
            % 새 좌표를 선택합니다
            r(r_out) = rmax * sqrt(rand(nout,1));
            r(r<rmin) = rmin;
            t(r_out) = 2*pi*(rand(nout,1));

            % 이제 극좌표를 직교좌표로 변환합니다

            cs(r_out,:) = [cos(t(r_out)), sin(t(r_out))];
            xy(r_out,:) = [r(r_out) r(r_out)] .* cs(r_out,:);

            % 새 직교좌표 속도를 계산합니다
            dxdy(r_out,:) = [dr(r_out) dr(r_out)] .* cs(r_out,:);
            oldxy(r_out, :)= xy(r_out,:);
        end;

        % 아주 느린 비벡터화 코드의 성능을 시험하려면 이 1을 0으로 바꾸세요:
        if 1
            % 다음 프레임의 선 행렬을 벡터화 방식으로 생성합니다:
            xymatrix(:, 1:2:(1+(2*ndots-2))) = xy';
            xymatrix(:, 2:2:(2+(2*ndots-2))) = oldxy';
        else
            % 다음 프레임의 선 행렬을 느린 방식으로 생성합니다:
            % MATLAB에서는 10-13배, Octave 3.2에서는 320배 더 느립니다!
            for j=0:ndots - 1
                xymatrix(:, 1 + i*2) = transpose(xy(i+1, :));
                xymatrix(:, 2 + i*2) = transpose(oldxy(i+1, :));
            end
        end

        vbl=Screen('Flip', w, vbl + (waitframes-0.5)*ifi);
    end;

    ShowCursor;
    sca;
catch
    ShowCursor;
    sca;
end
