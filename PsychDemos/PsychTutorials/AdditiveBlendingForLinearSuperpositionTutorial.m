function AdditiveBlendingForLinearSuperpositionTutorial(outputdevice, overlay, colorclut, doGainCorrection, useVulkan)
% AdditiveBlendingForLinearSuperpositionTutorial([outputdevice='None'][, overlay=1][, colorclut=0][, doGainCorrection=0][, useVulkan=0]);
%
% 부동소수점 Texture와 소스 가중치를 적용한 가산(additive) alpha 블렌딩을
% 함께 사용해 image patch의 선형 중첩(linear superposition)을 만드는 방법을
% 보여 줍니다. 여기서는 두 개의 격자(grating)를 겹쳐서 사용합니다. 가산
% alpha 블렌딩을 사용하기 때문에 두 격자가 수학적으로 정확하게, 즉 픽셀
% 단위로 휘도 값을 더하거나 빼는 방식으로 서로 겹쳐지는 것을 볼 수 있습니다.
% 이 데모는 최신 하드웨어에서 32비트 부동소수점 framebuffer를 사용합니다.
% 덕분에 모든 계산과 최종 자극에서 실질적으로 23비트의 정밀도를 얻을 수
% 있는데, 이는 현재 존재하는 어떤 디스플레이 장치도 구분할 수 없는
% 정밀도입니다. 이전 세대 하드웨어(NVidia Geforce 8800 또는 ATI Radeon
% HD2000보다 오래된 하드웨어)에서는 32 bpc 부동소수점 정밀도의 alpha
% 블렌딩이 지원되지 않습니다. 따라서 데모는 alpha 블렌딩이 동작하는 16 bpc
% 부동소수점 정밀도를 선택합니다. 이 경우 실질 정밀도는 11비트로, 특수
% 디스플레이 장치가 구분할 수 있는 수준보다 조금 낮습니다. 하지만 최종
% 감마 보정은 23비트 전체 정밀도로 수행되므로, 여분의 비트를 올바른
% 디스플레이 선형화(linearization)에 활용할 수 있습니다.
%
% 이 데모는 고정밀 디스플레이 출력 장치, 즉 표준 8비트보다 높은 정밀도로
% 휘도를 표시할 수 있는 디스플레이 확장 장치(display extender), 그래픽
% 카드, 디스플레이 모드를 위한 Psychtoolbox 지원도 보여 줍니다. 기본적으로는
% 일반 그래픽 카드의 표준 8비트 framebuffer를 사용해 시연합니다.
%
% 하지만 첫 번째 선택 인자 'outputdevice'를 지정하면 PTB가 지원하는 모든
% 장치 중에서 선택할 수 있습니다:
%
% 'NoneNoGamma' - 'None'과 같지만, PTB의 imaging pipeline이 제공하는 감마
% 보정을 끄고 표준 8비트 framebuffer를 사용합니다. 대개 바람직한 설정은
% 아니지만, 감마 보정 없이 디스플레이가 얼마나 더 빠르게 동작하는지
% 시험해 볼 수 있습니다.
%
% 'PseudoGray' - PseudoGray 디스플레이, 즉 "Bit stealing"입니다. 이 기법은
% 영리한 색상 렌더링 트릭을 사용해 표준 8비트 그래픽 하드웨어에서 최대
% 1786개의 서로 다른 휘도 수준을 인지하도록 만들어 줍니다. 자세한 내용과
% 참고 문헌은 "help CreatePseudoGrayLUT"를 보세요.
%
% 'Native10Bit' - 지원되는 모든 GPU에서 네이티브 10 bpc framebuffer 지원을
% 활성화합니다. 2006년경 이후의 모든 AMD GPU, 2010년경 이후의 Intel GPU,
% 2008년경 이후의 NVidia GPU가 Linux에서 이를 지원합니다. MS-Windows에서는
% 최신 NVidia Quadro 및 AMD Fire 전문 GPU에서도 비슷하게 동작합니다.
%
% 'Native11Bit' - Linux에서 일부 ATI Radeon X1xxx / HDxxx GPU를 DCE-8~DCE-12
% 디스플레이 엔진과 함께 사용할 때 네이티브 ~11 bpc framebuffer 지원을
% 활성화합니다. 이 GPU들은 이 특수 모드를 사용하면 색 채널당 ~11비트를
% 지원합니다(빨간색 11비트, 초록색 11비트, 파란색 10비트).
%
% 'Native16Bit' - Linux에서 Vulkan 디스플레이 백엔드와 함께 AMD GPU를 사용할
% 때 최대 16 bpc 네이티브 framebuffer 지원을 활성화합니다. 이렇게 하면
% 16 bpc framebuffer가 활성화되지만, 실제 비디오 출력 신호의 정밀도는 특정
% GPU, 연결 방식, 디스플레이에 따라 달라집니다. 2023년 기준으로 "Sea
% Islands" AMD GPU 제품군 이후 모델은 HDMI 또는 DisplayPort로 적합한
% 디스플레이에 최대 12 bpc 정밀도까지 출력할 수 있습니다.
%
% 'Native16BitFloat' - 적합한 운영체제와 그래픽 카드에서 네이티브 16비트
% 부동소수점(~11비트 선형) framebuffer 지원을 활성화합니다.
%
% 'VideoSwitcher' - Xiangrui Li 등의 VideoSwitcher(특수한 형태의 video
% attenuator, "help PsychVideoSwitcher" 참고)를 표준 "simple" 모드로
% 활성화합니다.
%
% 'VideoSwitcherCalibrated' - Xiangrui Li 등의 VideoSwitcher를 활성화하되,
% 보정된 lookup table을 사용하는 더 복잡한(그리고 더 정확할 수도 있는)
% 모드를 사용합니다("help PsychVideoSwitcher" 참고).
%
% 'Attenuator' - lookup table을 사용해 표준 Pelli & Zhang 방식 video
% attenuator 지원을 활성화합니다.
%
% 다음은 Cambridge Research Systems Bits++ 박스의 여러 동작 모드 지원입니다:
%
% 'Mono++' - 14비트 모노 출력 모드를 사용합니다. 색 인덱스 overlay를 함께
% 쓰거나(선택 인자 2번째 'overlay' 플래그가 1일 때이며, 기본값이 1입니다)
% overlay 없이 사용합니다.
%
% 'Color++' - 색 성분당 14비트 모드입니다.
%
% 다음은 VPixx Technologies DPixx (DataPixx) 박스의 여러 동작 모드 지원입니다:
%
% 'M16' - 16비트 모노 출력 모드를 사용합니다. 색 인덱스 overlay를 함께
% 쓰거나(선택 인자 2번째 'overlay' 플래그가 1일 때이며, 기본값이 1입니다)
% overlay 없이 사용합니다.
%
% 'C48' - 색 성분당 16비트 모드입니다.
%
%
% 'DualPipeHDR' - 이중 파이프라인(dual-pipeline) HDR 디스플레이 장치로의
% 실험적 출력을 사용합니다.
%
%
% 세 번째 선택 인자 'colorclut'을 지정하면 색 lookup table 기반의 색 보정
% 또는 매핑, 즉 휘도 값을 framebuffer의 RGB 값으로(해당되는 경우 강도
% 값으로) 매핑하는 기능을 사용합니다. 0이 아닌 값을 주면 다른 CLUT를
% 선택합니다. 자세한 설명은 코드를 참고하세요. 이는 원한다면 단순한
% 거듭제곱 법칙(power-law) 감마 보정 대신 CLUT 기반 색/강도 보정을 쓸 수
% 있다는 것을 보여 주기 위한 것입니다.
%
%
% 네 번째 선택 인자 'doGainCorrection'을 지정하고 1로 설정하면 디스플레이
% 픽셀별 gain 보정, 즉 비네팅 보정(vignetting correction)의 사용을
% 보여 줍니다. 픽셀마다 gain 계수로 밝기를 변조하며, gain은 화면 왼쪽
% 경계에서 오른쪽 경계까지 선형으로 증가합니다. 이 기능에 대한 자세한
% 내용은 "help VignettingCorrectionDemo"를 참고하세요.
%
%
% 다섯 번째 선택 인자 'useVulkan'을 지정하고 1로 설정하면 표준 OpenGL 기반
% 디스플레이 백엔드 대신 Vulkan 기반 디스플레이 백엔드를 사용하려고
% 시도합니다. 시스템 요구 사항과 주의 사항은 "help PsychVulkan"을
% 참고하세요. Linux에서 AMD 그래픽 카드의 Native16Bit 또는 Native16BitFloat
% 모드를 사용하려면 useVulkan을 1로 설정해야 합니다.
%
% 이 데모는 화면 중앙에 겹쳐진 두 개의 사인파 격자를 표시합니다. 커서
% 위/아래 키로 두 번째 격자를 서브픽셀 단위로 위아래로 이동할 수 있습니다.
% 커서 왼쪽/오른쪽 키로 두 번째 격자의 대비(contrast)를 바꿀 수 있습니다.
% 마우스로 두 번째 격자를 움직일 수 있고, 마우스 버튼을 누르면 시계 방향
% 또는 반시계 방향으로 회전시킬 수 있습니다. 'i'와 'd' 키로 감마 보정
% 알고리즘에 쓰이는 "encoding gamma" 계수를 바꿀 수 있습니다. ESC 키를
% 누르면 데모가 끝납니다. 실제로 ESC 키를 누른 뒤 몇 초 동안은 자극 변환
% 속도를 측정하기 위한 간단한 벤치마크가 실행됩니다.
%
% 'VideoSwitcher' 모드에서는 VideoSwitcher 장치에서 트리거 신호를 생성하는
% 방법을 보여 주기 위해 위아래로 움직이는 녹색빛 sync 라인도 함께
% 그립니다.
%
% 
% imaging pipeline(GLSL shader와 부동소수점 framebuffer)을 지원하는 하드웨어가
% 필요합니다. ATI Radeon X1000 이후, Geforce 6000 이후에서 잘 동작하며,
% Radeon HD 시리즈와 NVidia Geforce 8 / 9 시리즈 이후 같은 DirectX10
% 하드웨어에서는 더욱 잘 동작합니다.

% History:
% 16.04.2007 Written (MK).
% 13.08.2008 Cleaned up, commented, more help text etc... (MK).
% 18.03.2013 Cleaned up, changed contrast of gratings to sensible 0.25 (MK).
% 26.06.2014 Also show off Native11Bits framebuffers on AMD (MK).
% 17.09.2014 Also show off Native16Bits framebuffers on AMD (MK).
% 10.07.2019 Also show off Native16BitFloat framebuffers (MK).

KbName('UnifyKeyNames');
UpArrow = KbName('UpArrow');
DownArrow = KbName('DownArrow');
LeftArrow = KbName('LeftArrow');
RightArrow = KbName('RightArrow');
esc = KbName('ESCAPE');
space = KbName('space');
GammaIncrease = KbName('i');
GammaDecrease = KbName('d');

if nargin < 1 || isempty(outputdevice)
    outputdevice = 'None';
end

if nargin < 2 || isempty(overlay)
    overlay = 1;
end

if nargin < 3 || isempty(colorclut)
    colorclut = 0;
end

if nargin < 4 || isempty(doGainCorrection)
    doGainCorrection = 0;
end

if nargin < 5 || isempty(useVulkan)
    useVulkan = 0;
end

try
    % 이 스크립트는 OpenGL 기반 Psychtoolbox 버전에서만 제공되는 명령을
    % 호출합니다. OpenGL Psychtoolbox가 없는 컴퓨터에서 이 스크립트를
    % 실행하려고 하면 AssertOpenGL 명령이 오류 메시지를 출력합니다.
    AssertOpenGL;

    % 화면 목록을 가져와 화면 번호가 가장 큰 화면을 선택합니다.
    % 화면 0은 정의상 메뉴 막대가 있는 디스플레이입니다. 모니터 두 대를 연결한
    % 경우 보통 메뉴 막대가 없는 쪽을 자극 표시용 화면으로 사용합니다. 화면
    % 번호가 가장 큰 디스플레이를 고르는 것이 자극을 어디에 표시할지에 대한
    % 가장 좋은 추정입니다.
    screenNumber = max(Screen('Screens'));

    % 회색(강도 = 0.5) 배경의 더블 버퍼링 전체 화면 창을 열고, 16 또는
    % 32 bpc 부동소수점 framebuffer를 지원하도록 설정합니다.
    PsychImaging('PrepareConfiguration');

    % 디스플레이 백엔드로 Vulkan을 사용할까요?
    if useVulkan
        PsychImaging('AddTask', 'General', 'UseVulkanDisplay');
    end

    lrect = [];
    rrect = [];

    % 하드웨어가 32 bpc 부동소수점과 alpha 블렌딩의 동시 사용을 지원하면
    % 32 bpc 부동소수점 정밀도를 얻으려고 시도합니다. 그렇지 않으면 그리기와
    % alpha 블렌딩에는 16 bpc 부동소수점 framebuffer를, 감마 보정과 최종
    % 표시에는 32 bpc 버퍼를 사용합니다. 32 bpc 부동소수점 버퍼 대신 16 bpc
    % 부동소수점 버퍼를 써야 하는 경우 실질 자극 정밀도는 23비트에서 약
    % 11비트로 낮아집니다:
    PsychImaging('AddTask', 'General', 'FloatingPoint32BitIfPossible');

    switch outputdevice
        case {'Mono++'}
            if overlay
                % 색 인덱스 overlay를 지원하는 Mono++ 모드 사용:
                PsychImaging('AddTask', 'General', 'EnableBits++Mono++OutputWithOverlay');
            else
                % 색 overlay 없이 Mono++ 모드 사용:
                PsychImaging('AddTask', 'General', 'EnableBits++Mono++Output');
            end

        case {'Color++'}
            % Color++ 모드 사용: 짝수/홀수 픽셀 간 평균을 선택합니다(즉, 모드 2):
            PsychImaging('AddTask', 'General', 'EnableBits++Color++Output', 2);
            overlay = 0;

        case {'M16'}
            if overlay
                % 색 인덱스 overlay를 지원하는 Datapixx M16 모드 사용:
                PsychImaging('AddTask', 'General', 'EnableDataPixxM16OutputWithOverlay');
            else
                % 색 overlay 없이 Datapixx M16 모드 사용:
                PsychImaging('AddTask', 'General', 'EnableDataPixxM16Output');
            end

        case {'C48'}
            % Datapixx C48 모드 사용: 짝수/홀수 픽셀 간 평균을 선택합니다
            % (즉, 모드 2):
            PsychImaging('AddTask', 'General', 'EnableDataPixxC48Output', 2);
            overlay = 0;

        case {'Attenuator'}
            % 표준 Pelli & Zhang 방식 attenuator 드라이버를 사용합니다. 이
            % 드라이버는 원하는 강도 값을 attenuator를 구동할 RGB 삼중값으로
            % 매핑하기 위해 3행(빨간색, 초록색, 파란색 세 색 채널용) x n 슬롯
            % lookup table을 사용합니다. 최대 2^16개까지 슬롯을 지원하므로 최대
            % 16비트 휘도 정밀도를 얻을 수 있습니다. 이 데모에는 보정된 표가
            % 없으므로 2048 슬롯(11비트 정밀도) 표에 무작위 값을 채워 넣습니다:
            PsychImaging('AddTask', 'General', 'EnableGenericHighPrecisionLuminanceOutput', uint8(rand(3, 2048) * 255));
            overlay = 0;

        case {'VideoSwitcher'}
            % 전역 설정 파일의 btrr(파란색-빨간색 비율)만 사용해 보정된 출력을
            % 내보내는 VideoSwitcher의 simple opmode를 선택합니다:
            PsychImaging('AddTask', 'General', 'EnableVideoSwitcherSimpleLuminanceOutput', [], 1);

            % 장치를 고정밀 휘도 모드로 전환합니다:
            PsychVideoSwitcher('SwitchMode', screenNumber, 1);
            overlay = 0;

        case {'VideoSwitcherCalibrated'}
            % 다시 videoswitcher지만, BTRR에 더해 lookup table까지 불러오는
            % lookup-table 보정 모드입니다:
            PsychImaging('AddTask', 'General', 'EnableVideoSwitcherCalibratedLuminanceOutput', [], [], 1);

            % 장치를 고정밀 휘도 모드로 전환합니다:
            PsychVideoSwitcher('SwitchMode', screenNumber, 1);
            overlay = 0;

        case {'PseudoGray'}
            % bitstealing 즉 PseudoGray shader를 활성화합니다:
            PsychImaging('AddTask', 'General', 'EnablePseudoGrayOutput');
            overlay = 0;

        case {'Native10Bit'}
            % 특정 조건에서 ATI GPU의 10비트 framebuffer를 활성화합니다
            % (이 파일의 help 참고):
            PsychImaging('AddTask', 'General', 'EnableNative10BitFramebuffer');
            overlay = 0;

        case {'Native11Bit'}
            % 특정 조건에서 ATI GPU의 ~11비트 framebuffer를 활성화합니다
            % (이 파일의 help 참고):
            PsychImaging('AddTask', 'General', 'EnableNative11BitFramebuffer');
            overlay = 0;

        case {'Native16Bit'}
            % 특정 조건에서 AMD GPU의 최대 16비트 framebuffer를 활성화합니다
            % (이 파일의 help 참고):
            PsychImaging('AddTask', 'General', 'EnableNative16BitFramebuffer');
            overlay = 0;

        case {'Native16BitFloat'}
            % 특정 조건에서 네이티브 16비트 부동소수점 framebuffer를
            % 활성화합니다. 현재는 Windows-10의 NVidia GeForce 1000 이후
            % 모델에서만 동작하는 것으로 알려져 있습니다:
            PsychImaging('AddTask', 'General', 'EnableNative16BitFloatingPointFramebuffer');
            overlay = 0;

        case {'None'}
            % 고정밀 출력 없이 일반 8비트 framebuffer만 사용하되, 소프트웨어
            % 감마 보정은 적용합니다:
            PsychImaging('AddTask', 'General', 'NormalizedHighresColorRange');
            overlay = 0;

        case {'NoneNoGamma'}
            % 고정밀 출력 없이 일반 8비트 framebuffer만 사용하며, 감마 보정도
            % 하지 않습니다:
            PsychImaging('AddTask', 'General', 'NormalizedHighresColorRange');
            overlay = 0;

        case {'DualPipeHDR'}
            % 실험적 이중 디스플레이, 이중 파이프라인 HDR 출력을 활성화합니다:

            % 단일 화면 출력과 이중 화면 출력을 처리합니다:
            if length(Screen('Screens')) == 1
                lrect = [0 0 600 600];
                rrect = [601 0 1201 600];
            end

            % 실제 출력 모드를 요청합니다:
            PsychImaging('AddTask', 'General', 'EnableDualPipeHDROutput', min(Screen('Screens')), rrect);
            overlay = 0;

        otherwise
            error('Unknown "outputdevice" provided.');
    end

    if doGainCorrection
        % 디스플레이용 픽셀별 2D gain 보정을 요청합니다:
        PsychImaging('AddTask', 'AllViews', 'DisplayColorCorrection', 'GainMatrix');
    end

    % 보정된 video switcher 모드나 no-gamma 모드에서는 감마 보정을 사용하지
    % 않습니다. 두 경우 모두 감마 보정이 의미가 없기 때문입니다:
    if ~strcmp(outputdevice, 'NoneNoGamma')
        if ~colorclut
            % 색 보정 방법을 선택합니다: 'SimpleGamma'는 거듭제곱 법칙으로
            % 단색 자극에 단순 감마 보정을 적용합니다. 즉, Lout = Lin ^ gamma.
            PsychImaging('AddTask', 'FinalFormatting', 'DisplayColorCorrection', 'SimpleGamma');
            doTheGamma =1;
        else
            % CLUT 기반 색 보정을 사용합니다:
            PsychImaging('AddTask', 'FinalFormatting', 'DisplayColorCorrection', 'LookupTable');
            doTheGamma =0;
        end
    else
        doTheGamma = 0;
    end

    %PsychImaging('AddTask', 'General', 'InterleavedLineStereo', 0);

    % 마지막으로 위에서 지정한 PsychImaging 호출에 따라 창을 열고, 배경색 0.5,
    % 즉 50% 휘도로 지웁니다:
    [w, wRect]=PsychImaging('OpenWindow', screenNumber, 0.5, lrect);

    % Bits++ 박스 Mono++ 모드나 DPixx 박스 M16 모드에서 overlay를 사용할까요?
    if overlay
        % overlay 창 핸들을 가져옵니다. 이 창에 그리면 overlay에 반영됩니다:
        wo = PsychImaging('GetOverlayWindow', w);
        Screen('Preference','TextAntiAliasing', 1);
        Screen('Preference','TextAlphaBlending', 1);
    else
        wo = 0;
    end

    % 보정된 VideoSwitcher 변환 드라이버를 사용 중입니까?
    if strcmp(outputdevice, 'VideoSwitcherCalibrated')
        % 배경 휘도를 드라이버에 알려 줍니다. 이렇게 하면 자극 변환 속도를
        % 상당히 높일 수 있습니다:
        PsychVideoSwitcher('SetBackgroundLuminanceHint', w, 0.5);
    end

    % 색 보정용 CLUT를 지정할까요?
    if colorclut
        % 예.
        switch colorclut
            case 1
                % 효과를 보기 위해 표준 colormap() 3채널 RGB CLUT를 만듭니다:
                clut = colormap;
            case 2
                % 초록색 채널을 반전한 1024 슬롯 CLUT:
                clut = ((0:1/1023:1)' * ones(1, 3));
                clut(:, 2) = 1 - clut(:, 2);
            case 3
                % 중간 값을 선형 보간하는 두 슬롯짜리 단순 반전 단일 채널
                % (휘도) 맵:
                clut = 1 - (0:1)';
            case 4
                % 극단적 증폭 CLUT:
                clut = 3800 * (0:1)';
            otherwise
                clut = colormap;
        end

        % CLUT를 지정합니다:
        PsychColorCorrection('SetLookupTable', w, clut);
    end

    if doTheGamma
        % 대비 보정을 위해 초기 encoding gamma를 설정합니다. 대부분의
        % 디스플레이가 1.8~2.2 사이에 있으므로, decoding gamma가 2.0인
        % 디스플레이를 기준으로 하는 것이 좋은 절충입니다:
        gamma = 1 / 2.0;
        PsychColorCorrection('SetEncodingGamma', w, gamma);
    else
        gamma = 1;
    end

    % 이제부터 모든 색 값은 표시 가능한 휘도 범위인 0.0~1.0으로 지정해야
    % 합니다. 중간 계산 결과로는 이 범위를 벗어난 값도 허용되지만, 최종 자극
    % 이미지는 0~1 범위 안에 있어야 하며 그렇지 않으면 결과가 정의되지
    % 않습니다.
    [width, height]=Screen('WindowSize', w);

    if doGainCorrection
        % 디스플레이 gain 보정 지원을 시험합니다:
        gainmatrix = meshgrid(1:width, 1:height) / width * 1.5;
        PsychColorCorrection('SetGainMatrix', w, gainmatrix);
    end

    % alpha 블렌딩을 활성화합니다. 소스 alpha를 반영하는 가산 모드로
    % 전환합니다:
    Screen('BlendFunction', w, GL_SRC_ALPHA, GL_ONE);

    inc=0.25;

    % 정지 격자의 한 프레임을 계산합니다. 전체 크기는 화면 크기의
    % 1/3입니다:
    s=min(width, height) / 6;
    [x,y]=meshgrid(-s:s-1, -s:s-1);
    angle=30*pi/180; % 30도 방향.
    f=0.01*2*pi; % 주기/픽셀
    a=cos(angle)*f;
    b=sin(angle)*f;

    % 격자 Texture를 만듭니다:
    m=sin(a*x+b*y);
    tex=Screen('MakeTexture', w, m,[],[], 2);

    % 회색 배경을 표시합니다:
    Screen('Flip', w);

    i=0;
    rotate = 0;
    yd =0;
    show2nd = 1;

    if overlay
        Screen('TextSize', wo, 18);
    else
        Screen('TextSize', w, 18);
    end

    % 마우스를 자극 화면 중앙에 두고, 마우스 커서를 보이지 않게 합니다:
    [cx, cy] = RectCenter(wRect);
    SetMouse(cx, cy, w);
    HideCursor(screenNumber);
    framecount = 0;

    tstart = GetSecs;

    % 애니메이션 루프:
    while 1
        Screen('DrawTexture', w, tex, [], [], [], [], 0.25);
        i=i+rotate;
        [x,y,buttons]=GetMouse(w);
        [x,y] = RemapMouse(w, 'AllViews', x, y);
        if any(buttons)
            if buttons(1)
                i=i+0.1;
            end
            if buttons(2)
                i=i-0.1;
            end
        end

        if show2nd
           dstRect=CenterRectOnPoint(Screen('Rect', tex), x, y+yd);
           Screen('DrawTexture', w, tex, [], dstRect, i, [], inc);
        end

        [d1, d2, keycode]=KbCheck; %#ok<*ASGLU>
        if d1
            if keycode(UpArrow)
                yd=yd-0.1;
            end

            if keycode(DownArrow)
                yd=yd+0.1;
            end

            if keycode(LeftArrow) && inc >= 0.001
                inc=inc-0.001;
            end

            if keycode(RightArrow) && inc <= 0.999
                inc=inc+0.001;
            end

            % encoding gamma를 바꿀까요?
            if keycode(GammaIncrease) && doTheGamma
                gamma = min(gamma+0.001, 1.0);
                PsychColorCorrection('SetEncodingGamma', w, gamma);
            end

            if keycode(GammaDecrease) && doTheGamma
                gamma = max(gamma-0.001, 0.0);
                PsychColorCorrection('SetEncodingGamma', w, gamma);
            end

            if keycode(space)
                show2nd = 1-show2nd;
                KbReleaseWait;
                if show2nd
                    HideCursor(screenNumber);
                else
                    ShowCursor(screenNumber);
                end
            end

            if keycode(esc)
                break;
            end
        end

        txt0= 'At startup:\ngrating = sin(f*cos(angle)*x + f*sin(angle)*y);         % Compute luminance grating matrix in Matlab.\n';
        txt1= 'tex = Screen(''MakeTexture'', win, grating, [], [], 2); % Convert it into a 32bpc floating point texture.\n';
        txt2= 'Screen(''BlendFunction'', win, GL_SRC_ALPHA, GL_ONE);   % Enable additive alpha-blending.\n\nIn Display loop:\n\n';
        txt3= 'Screen(''DrawTexture'', win, tex, [], [], [], [], 0.25); % Draw static grating at center of screen.\n';
        txt4 = sprintf('Screen(''DrawTexture'', win, tex, [], [%i %i %i %i], %f, [], %f);\n', dstRect(1), dstRect(2), dstRect(3), dstRect(4), i, inc);
        txt5 = sprintf('\nEncoding Gamma is %f --> Correction for a %f gamma display.', gamma, 1/gamma);

        if overlay
            % overlay 창은 직접 지워야 합니다:
            Screen('FillRect', wo, 0);
            % 여기서는 정규화된 0~1 범위가 아니라 0~255 범위의 텍스트 색상
            % 값을 사용해야 합니다:
            DrawFormattedText(wo, [txt0 txt1 txt2 txt3 txt4 txt5], 0, 20, 255);
        else
            DrawFormattedText(w, [txt0 txt1 txt2 txt3 txt4 txt5], 0, 20, 1.0);
        end

        framecount = framecount + 1;

        % 재미 삼아: VideoSwitcher용 트리거 신호를 보내도록 특정 스캔라인을
        % 설정합니다. VideoSwitcher 드라이버가 선택되지 않았으면 아무 일도
        % 하지 않습니다. 30 redraw cycle마다 1 redraw cycle 동안 트리거를
        % 보냅니다. 트리거 라인은 특별한 이유 없이 스캔라인 10에 둡니다:
        if mod(framecount, 30) == 0
            PsychVideoSwitcher('SetTrigger', w, 10, 1);
        end

        % 다음 display retrace에 자극을 표시합니다:
        Screen('Flip', w);
    end

    % 완료.
    avgfps = framecount / (GetSecs - tstart);
    fprintf('Average redraw rate in demo was %f Hz.\n', avgfps);

    % 다시 한 번, 변환 속도만 시험하기 위한 빠른 벤치마크입니다. 버퍼 교체의
    % retrace 동기화를 끄고 가능한 한 빠르게 실행합니다!
    nmaxbench = 300;
    tstart = Screen('Flip', w);
    for i=1:nmaxbench
        Screen('Flip', w, 0, 2, 2);
    end
    tend = Screen('Flip', w);
    fprintf('Average update rate in pipeline was %f Hz.\n', nmaxbench / (tend - tstart));

    Screen('Preference','TextAntiAliasing', 1);
    Screen('Preference','TextAlphaBlending', 0);
    % 끝났습니다. 모든 창과 Texture를 닫습니다:
    sca;

catch %#ok<*CTCH>
    % 이 "catch" 블록은 위 "try" 블록에서 오류가 발생했을 때 실행됩니다.
    % 중요한 점은 화면 창이 열려 있으면 반드시 닫는다는 것입니다.
    ShowCursor(screenNumber);
    sca;
    Screen('Preference','TextAntiAliasing', 1);
    Screen('Preference','TextAlphaBlending', 0);
    psychrethrow(psychlasterror);
end %try..catch..

if ~isempty(strfind(outputdevice, 'VideoSwitcher')) %#ok<STREMP>
    % VideoSwitcher가 활성 상태였다면 표준 RGB 데스크톱 디스플레이 모드로
    % 다시 전환합니다:
    PsychVideoSwitcher('SwitchMode', screenNumber, 0);
end

% 필요하면 gfx gammatable을 복원합니다:
RestoreCluts;

return;
