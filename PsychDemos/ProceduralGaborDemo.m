function ProceduralGaborDemo(benchmark, nonsymmetric)
% ProceduralGaborDemo([benchmark=0][, nonsymmetric=0])
%
% 이 데모는 절차적(procedural) 텍스처 매핑을 사용해 Gabor patch(가버 패치)를
% 빠르게 그리는 방법을 보여줍니다. GLSL shading language와 vertex/fragment
% shader를 지원하는 그래픽 하드웨어에서만 동작합니다.
%
% Gabor는 텍스처에 미리 저장되지 않고, 작은 알고리즘인 절차적 텍스처
% shader가 GPU(그래픽 프로세서)에서 실행되어 만들어집니다. 속도가 매우 빠르고
% 효율적이며, Gabor patch의 모든 파라미터를 각각 개별적으로 설정할 수 있습니다.
%
% 기본적으로 선택적 'nonsymmetric' 플래그를 주지 않거나 0으로 두면 대칭인
% 원형 Gabor만 그립니다. 플래그를 1로 설정하면 가로세로 비율(aspect ratio)이
% 1이 아닌 타원형 Gabor도 함께 그립니다. 대칭 Gabor로 제한하면 그리기 속도를
% 추가로 높일 수 있으므로(2세대 MacBookPro에서 약 15%) "속도"가 중요한 경우
% 유용합니다.
%
% 이 데모는 속도 벤치마크이자 정확도 테스트입니다. 선택적 benchmark 플래그를
% 2로 설정해 실행하면 GPU(새 방식)와 Matlab 코드로 Gabor patch를 번갈아
% 그리는 루프를 돌면서 이미지를 다시 읽어 들여, 기존 Matlab 방식과 새 GPU
% 방식 사이의 최대 오차를 계산합니다. 최대 오차 값과 오차 분포 그림을 통해
% 절차적 shading이 현재 시스템에서 올바르게 동작하는지, 그리고 정확도가
% 용도에 충분한지 판단할 수 있습니다. 벤치마크 모드(플래그 1)에서는 Gabor를
% 최대한 빠르게 그려 시스템이 낼 수 있는 최대 Gabor 그리기 속도를 측정합니다.
%
% 기본값인 benchmark==0에서는 보기 좋게 그려진 Gabor를 보여주기만 합니다.
%
% OS/X 10.4.11에서 Radeon X1600을 장착한 MacBookPro의 전형적인 결과는
% 다음과 같습니다. 정확도: Matlab 참조 코드에 대한 오차는 0.0005536900으로
% 약 2000분의 1이며, 이는 11 bit DAC 해상도의 그래픽 시스템에서 완벽한 표시에
% 해당합니다. 오차는 공간주파수와 절대 크기에 따라 달라지므로, 일반적인
% 자극에서는 실제 오차가 더 작은 경우가 많습니다. 위 값은 이 스크립트에
% 하드코딩된 설정에서 측정한 오차일 뿐입니다. 전형적인 속도는 초당 2800
% 프레임입니다.
%
% Radeon HD 2400 XT에서의 오차는 0.0000842185로 약 11000분의 1이며,
% 13 bit DAC 해상도의 그래픽 시스템에서 완벽한 표시에 해당합니다.
%
% OS/X 10.6에서 Radeon HD 5870의 오차는 0.0000274425 단위로 약 15 bit의
% 유효 해상도이며, 프레임레이트는 8175 fps입니다.
%
% NVidia Geforce7800과 최신 드라이버를 사용하는 WindowsXP의 Intel Pentium IV
% 전형적인 결과: 오차는 0.0000146741 단위로 68000분의 1이므로, 15 bit DAC을
% 가진 디스플레이에서도 완벽하게 표시됩니다. 프레임레이트는 초당 약 2344
% 프레임입니다.
%
% OS/X에서 Geforce 8800은 최대 오차 약 0.0000207 단위와 초당 3029 프레임의
% 최대 fps를 달성합니다.
%
% 성능과 정확도 결과는 그래픽카드 모델, 그래픽 드라이버 버전, 그리고 운영체제에
% 따라 달라집니다. 다른 시스템에서 측정할 때는 일관된 결과를 위해 항상 먼저
% 확인하십시오! 다만 그래픽카드가 최신일수록 더 빠르고 정확하며, 최신 세대의
% 카드는 시각 연구에 "완벽"할 정도로 기대됩니다.
%
% 한 프레임에 많은 Gabor를 그리고 싶다면 이 스크립트처럼 하지 말고,
% Screen('DrawTextures', ...)의 일괄(batch) 그리기 버전을 사용하십시오
% (예: DrawingSpeedTest.m 참고). 이렇게 하면 모든 Gabor의 설정(파라미터)을
% 한 행렬에 담아 한 번의 Screen('DrawTextures') 호출로 보낼 수 있어 더 효율적이고
% 훨씬 빠릅니다!
%

% History:
% 11/26/2007 Written (MK).
% 01/03/2008 Fine tuning, help update, support for asymmetric gabors. (MK).
% 09/03/2010 Change 180+phase to 180-phase in 'DrawTextures', so phase
%            definition for Matlab reference code and GPU code match. (MK).
%            -> Reported by Xiangrui Li.

% 기본값은 모드 0으로, 보기 좋은 데모만 실행합니다.
if nargin < 1
    benchmark = [];
end

if isempty(benchmark)
    benchmark = 0;
end

if nargin < 2
    nonsymmetric = [];
end

if isempty(nonsymmetric)
    nonsymmetric = 0;
end

% 이전 figure 플롯을 모두 닫습니다:
close all;

% Octave의 새 플로팅 백엔드 'fltk'는 내부적으로 OpenGL을 사용하기 때문에
% Screen()과 충돌합니다. 문제는 우리도 모르는 사이에 현재 바인딩된 OpenGL
% 렌더링 컨텍스트를 바꿔 버리는데, 아직 이를 방어하지 못한다는 점입니다.
% Screen() 내부에서 근본적으로 해결할 때까지, 임시 방편으로 플로팅 백엔드를
% gnuplot으로 전환해 이 문제를 피합니다:
if IsOctave && exist('graphics_toolkit')
    graphics_toolkit ('gnuplot');
end

% 기본 설정과 단위 색상 범위:
PsychDefaultSetup(2);

% Gabor patch의 초기 자극 파라미터:
res = 1*[323 323];
phase = 0;
sc = 50.0;
freq = .1;
tilt = 0;
contrast = 100.0;
aspectratio = 1.0;

% 빠른 데모이므로 synctest를 비활성화합니다:
oldSyncLevel = Screen('Preference', 'SkipSyncTests', 2);

% 가장 큰 id의 화면, 즉 보조 디스플레이를 선택합니다:
screenid = max(Screen('Screens'));

PsychImaging('PrepareConfiguration');

% 모드에 따라 imagingMode와 창 위치/크기를 설정합니다:
if benchmark==2
    rect = [0 0 res(1) res(2)];
    PsychImaging('AddTask','General', 'FloatingPoint32Bit');
else
    rect = [];
end

% 해당 디스플레이에 전체 화면 onscreen window를 열고, 배경색은 최대 밝기의
% 50%인 회색에 해당하는 0.5로 지정합니다:
win = PsychImaging('OpenWindow', screenid, 0.5, rect);

tw = res(1);
th = res(2);
x=tw/2;
y=th/2;

% tw x th 픽셀 크기의 Gabor를 위한 절차적 Gabor 텍스처를 만들고,
% RGB 색상 오프셋은 50% 회색인 0.5로 지정합니다.
gabortex = CreateProceduralGabor(win, tw, th, nonsymmetric, [0.5 0.5 0.5 0.0]);

% 아래 벤치마크 실행 전에 그래픽 하드웨어를 준비시키고, 벤치마크 루프 안에서
% 일회성 초기화 작업이 일어나지 않도록 Gabor를 한 번 미리 그립니다.
% 파라미터 설명은 아래를 참고하십시오...
Screen('DrawTexture', win, gabortex, [], [], 90+tilt, [], [], [], [], kPsychDontDoRotation, [phase+180, freq, sc, contrast, aspectratio, 0, 0, 0]);

% 회색 배경으로 첫 Flip을 수행하고 화면 재생(vertical retrace)에 동기화합니다:
vbl = Screen('Flip', win);
ts = vbl;
count = 0;
totmax = 0;

% 애니메이션 루프: 10000회 반복합니다:
while count < 10000
    count = count + 1;

    % 새 회전 각도를 설정합니다:
    tilt = count/10;

    % phase와 aspectratio도 함께 변화시킵니다...
    if benchmark == 0
        phase = count * 10;
        aspectratio = 1 + count * 0.01;
    end

    % 비벤치마크 모드에서는 이상적인 결과와 비교할 참조값으로서 Matlab으로도
    % Gabor patch를 계산합니다:
    if benchmark == 2
        sf = freq;
        [gab_x gab_y] = meshgrid(0:(res(1)-1), 0:(res(2)-1));
        a=cos(deg2rad(tilt))*sf*360;
        b=sin(deg2rad(tilt))*sf*360;
        multConst=1/(sqrt(2*pi)*sc);
        x_factor=-1*(gab_x-x).^2;
        y_factor=-1*(gab_y-y).^2;
        sinWave=sin(deg2rad(a*(gab_x - x) + b*(gab_y - y)+phase));
        varScale=2*sc^2;
        m=0.5 + contrast*(multConst*exp(x_factor/varScale+y_factor/varScale).*sinWave)';
        %imshow(m);
        %drawnow;
    end

    % Gabor patch를 그립니다. 다른 텍스처와 마찬가지로 'DrawTexture'로 절차적
    % 텍스처를 그리되, Gabor 파라미터를 선택적 'auxParameters'로 전달합니다.
    Screen('DrawTexture', win, gabortex, [], [], 90+tilt, [], [], [], [], kPsychDontDoRotation, [180-phase, freq, sc, contrast, aspectratio, 0, 0, 0]);

    if benchmark > 0
        % 재생 동기화도 하지 않고 backbuffer를 지우지도 않은 채 최대한 빠르게
        % 실행합니다. 디스플레이 속도가 아니라 Gabor 그리기 속도를 측정하는
        % 것이 목적입니다.
        Screen('Flip', win, 0, 2, 2);
    else
        % 보기 좋은 Gabor를 위해 정상 주사율에 맞춰 실행합니다:
        Screen('Flip', win);
    end

    % 비벤치마크 모드에서는 이제 framebuffer에서 그려진 Gabor를 다시 읽어와
    % Matlab 참조값과 비교합니다:
    if benchmark == 2
        % 첫 번째 색상 채널만 부동소수점 정밀도로 다시 읽어옵니다:
        mgpu = Screen('GetImage', win, [], 'drawBuffer', 1, 1);

        %imshow(mgpu);
        %drawnow;
        % imagesc(mgpu);
        % colorbar;
        % drawnow;
        % maxval = max(max(mgpu))
        % minval = min(min(mgpu))

        % 픽셀별 절대 차이를 계산해 차이 이미지를 만듭니다:
        dimg = abs(mgpu - m);

        % 'totmax'에 최대 차이 값을 계산합니다:
        maxdiff = max(max(dimg));
        totmax = max([maxdiff totmax]);

        % 색상으로 구분된 차이 이미지를 표시합니다:
        imagesc(dimg);
        colorbar;
        drawnow;
    end

    if benchmark~=1
        % 중단 요청이 있었는지 키 입력을 확인합니다:
        if KbCheck
            break;
        end
    end
end

% 이 지점에 도달했을 때 모든 그리기가 끝났음을 보장하기 위해 마지막으로
% 동기화된 Flip을 수행합니다:
tend = Screen('Flip', win);

% 완료. fps 통계를 출력합니다:
avgfps = count / (tend - ts);
fprintf('The average framerate was %f frames per second.\n', avgfps);

% 비벤치마크 모드에서 오차 측정값을 출력합니다:
if benchmark == 2
    fprintf('The maximum difference between GPU and Matlab was %5.10f units.\n', totmax);
end

% 창을 닫고 모든 리소스를 해제합니다:
sca;

% synctest의 이전 설정을 복원합니다:
Screen('Preference', 'SkipSyncTests', oldSyncLevel);

% 완료.
return;

function radians = deg2rad(degrees)
    radians = degrees * pi / 180;
return
