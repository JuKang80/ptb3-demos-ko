function StereoDemo(stereoMode)
% StereoDemo(stereoMode)
%
% OpenGL-Psychtoolbox를 사용해 입체(stereoscopic) 자극을 제시하는 방법을
% 보여 주는 데모입니다.
%
% 더 이상 사용을 권장하지 않습니다(DEPRECATED)! 이 데모는 레거시 스테레오
% 지원만 보여 줍니다.
% 최신 그래픽 카드를 사용 중이라면 ImagingStereoDemo.m을 대신 참고하세요.
% 그 데모는 Psychtoolbox로 입체 자극을 제시하는 훨씬 더 좋고 유연하며
% 견고한 방법을 보여 줍니다.
%
%
% 언제든지 아무 키나 누르면 데모를 중단합니다.
%
% stereoMode는 사용할 입체 표시 알고리즘의 유형을 지정합니다:
%
% 0 == 모노 표시 - 스테레오를 전혀 사용하지 않습니다.
%
% 1 == 프레임 교대(Flip frame) 스테레오(시간적으로 교차) - 운영 체제가
% 지원하는 셔터 안경(예: CrystalEyes 셔터 안경)이 필요합니다.
%
% 2 == 왼쪽 눈 = 위쪽인 상하 이미지 스테레오이며, 특수한
% CrystalEyes 하드웨어에도 사용할 수 있습니다.
%
% 3 == 위와 같지만 왼쪽 눈 = 아래쪽입니다.
%
% 4 == 자유 융합(free fusion, 왼쪽 눈 = 왼쪽, 오른쪽 눈 = 오른쪽):
% screenid를 0으로 설정한 것과 함께 MS-Windows 듀얼 디스플레이 환경에서
% 스테레오 출력에 사용하면 됩니다.
%
% 5 == 교차 융합(cross fusion, 왼쪽 눈 = 오른쪽 ...)
%
% 6-9 == 색 필터 안경을 위한 서로 다른 아나글리프(anaglyph) 스테레오 모드:
%
% 6 == Red-Green
% 7 == Green-Red
% 8 == Red-Blue
% 9 == Blue-Red
%
% 10 == 듀얼 창(dual-window) 스테레오: 온스크린 창을 두 개 열며, 첫 번째
% 창은 왼쪽 눈 화면을, 두 번째 창은 오른쪽 눈 화면을 표시합니다. 모든 그리기와
% Flip 명령은 첫 번째 창으로 보내면 PTB가 나머지를 알아서 처리합니다. 이
% 모드는 주로 MacOS/X의 듀얼 디스플레이 스테레오에 유용합니다. 비교적 최신
% 그래픽 하드웨어에서만 동작하며, 지원되지 않는 하드웨어에서는 오류와 함께
% 중단됩니다.
%
% 11 == 모드 1(프레임 순차)과 같지만, 그래픽 카드가 지원하는 네이티브
% 방식 대신 Screen의 내장 방식을 사용합니다.
%

% Authors:
% Finnegan Calabro  - fcalabro@bu.edu
% Mario Kleiner     - mario.kleiner at tuebingen.mpg.de
%

if nargin < 1
    % stereoMode를 지정하지 않으면 아나글리프 스테레오로 시작합니다. 어떤
    % 디스플레이 하드웨어에서도 안전한 선택입니다...
    stereoMode=8;
end;

% 이 스크립트는 OpenGL 기반 Psychtoolbox에서만 사용할 수 있는 Psychtoolbox
% 명령을 호출합니다. (지금까지 OS X Psychtoolbox가 유일한 OpenGL 기반
% Psychtoolbox입니다.) OpenGL Psychtoolbox가 없는 컴퓨터에서 이 스크립트를
% 실행하려고 하면 AssertPsychOpenGL 명령이 오류 메시지를 출력합니다.
AssertOpenGL;

try
    % Screen 목록을 가져와 가장 높은 화면 번호를 가진 화면을 고릅니다.
    % 정의상 Screen 0은 메뉴 막대가 있는 디스플레이입니다. 모니터 두 대가
    % 연결된 경우 메뉴 막대가 없는 쪽을 자극 디스플레이로 쓰는 일이 많습니다.
    % 가장 높은 디스플레이 번호를 선택하는 것이 자극을 어디에 표시할지에 대한
    % 가장 좋은 추측입니다.
    scrnNum = max(Screen('Screens'));

    % Windows 전용 우회 처리: 모드 4 또는 5를 요청하면 화면 0을 대상 화면으로
    % 선택합니다. 그러면 멀티 디스플레이 환경에서 여러 모니터에 걸친 창이
    % 열리는데, 이 모드에서는 보통 그것이 원하는 동작입니다.
    if IsWin && (stereoMode==4 || stereoMode==5)
       scrnNum = 0;
    end

    % 듀얼 디스플레이/듀얼 창 스테레오를 요청했습니까?
    if stereoMode == 10
        % 예. 두 시점을 위한 별도의 디스플레이가 최소 두 개 있습니까?
        if length(Screen('Screens')) < 2
            error('Sorry, for stereoMode 10 you''ll need at least 2 separate display screens in non-mirrored mode.');
        end
        
        if ~IsWin
            % 왼쪽 눈 화면(마스터 창)을 기본 디스플레이에 할당합니다:
            scrnNum = 0;
        else
            % 왼쪽 눈 화면(마스터 창)을 기본 디스플레이에 할당합니다:
            scrnNum = 1;
        end
    end
    
    % 자극 설정:
    numDots = 1000;
    vel = 1;   % 픽셀/프레임
    dotSize = 4;
    dots = zeros(3, numDots);

    xmax = 300;
    ymax = xmax;

    f = 4*pi/xmax;
    amp = 16;

    dots(1, :) = 2*(xmax)*rand(1, numDots) - xmax;
    dots(2, :) = 2*(ymax)*rand(1, numDots) - ymax;

    % 요청한 스테레오 모드로 이중 버퍼 온스크린 창을 엽니다:
    [windowPtr, windowRect]=Screen('OpenWindow', scrnNum, BlackIndex(scrnNum), [], [], [], stereoMode);
    
    % 이 호출은 프레임 순차 스테레오 모드에서 파란색 동기화 선의 색상을
    % 파란색으로 바꿉니다:
    % SetStereoBlueLineSyncParameters(windowPtr, [], [], [0,0,1]);
    
    if stereoMode == 10
        % 듀얼 창/듀얼 디스플레이 모드에서는 보조 화면에 슬레이브 창을
        % 엽니다. "마스터 창"과 같은 매개변수로 이 창을 연 뒤에는 실험이 끝날
        % 때까지 이 창을 더 이상 건드리지 않는다는 점에 유의하세요. PTB가
        % 스테레오 디스플레이 설정에 맞게 이 창을 자동으로 관리합니다. 그래서
        % 이 창의 창 핸들에는 관심조차 없습니다:
        if IsWin
            slaveScreen = 2;
        else
            slaveScreen = 1;
        end
        Screen('OpenWindow', slaveScreen, BlackIndex(slaveScreen), [], [], [], stereoMode);
    end
    
    % 지워진 시작 화면을 표시합니다:
    Screen('Flip', windowPtr);
    
    % 점을 부드럽게(안티에일리어싱) 그리기 위해 alpha-blending을 설정합니다:
    Screen('BlendFunction', windowPtr, 'GL_SRC_ALPHA', 'GL_ONE_MINUS_SRC_ALPHA');

    col1 = WhiteIndex(scrnNum);
    col2 = col1;
    i = 1;
    keyIsDown = 0;
    center = [0 0];
    sigma = 50;
    xvel = 2*vel*rand(1,1)-vel;
    yvel = 2*vel*rand(1,1)-vel;

    % Flip을 실행해 VBL과 동기화하고 시작 타임스탬프를 t에 저장합니다:
    t = Screen('Flip', windowPtr);
    onset = t;
    
    % 키를 누를 때까지 실행합니다:
    while ~KbCheck
        % 이 프레임의 점 위치와 오프셋을 계산합니다:
        center = center + [xvel yvel];
        if center(1) > xmax || center(1) < -xmax
            xvel = -xvel;
        end

        if center(2) > ymax || center(2) < -ymax
            yvel = -yvel;
        end

        dots(3, :) = -amp.*exp(-(dots(1, :) - center(1)).^2 / (2*sigma*sigma)).*exp(-(dots(2, :) - center(2)).^2 / (2*sigma*sigma));

        % 그리기를 위해 왼쪽 눈 이미지 버퍼를 선택합니다:
        Screen('SelectStereoDrawBuffer', windowPtr, 0);
        % 왼쪽 자극을 그립니다:
        Screen('DrawDots', windowPtr, dots(1:2, :) + [dots(3, :)/2; zeros(1, numDots)], dotSize, col1, [windowRect(3:4)/2], 1);

        % 그리기를 위해 오른쪽 눈 이미지 버퍼를 선택합니다:
        Screen('SelectStereoDrawBuffer', windowPtr, 1);
        % 오른쪽 자극을 그립니다:
        Screen('DrawDots', windowPtr, dots(1:2, :) - [dots(3, :)/2; zeros(1, numDots)], dotSize, col2, [windowRect(3:4)/2], 1);

        % 새 자극을 표시한 뒤 자극 개시 시각을 측정하고 벡터 t에 기록합니다:
        onset = Screen('Flip', windowPtr, onset+0.001);
        t = [t onset];
    end

    % 끝났습니다. 온스크린 창을 닫습니다:
    Screen('CloseAll')

    % 타이밍 통계를 계산해 표시합니다:
    dt = t(2:end) - t(1:end-1);
    disp(sprintf('N.Dots\tMean (s)\tMax (s)\t%%>20ms\t%%>30ms\n'));
    disp(sprintf('%d\t%5.3f\t%5.3f\t%5.2f\t%5.2f\n', numDots, mean(dt), max(dt), sum(dt > 0.020)/length(dt), sum(dt > 0.030)/length(dt)));

    % 작업이 끝났습니다.

catch
    % 오류가 발생한 경우 실행됩니다. 온스크린 창을 닫습니다:
    sca;
    psychrethrow(psychlasterror);
end;
