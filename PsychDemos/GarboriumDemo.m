function GarboriumDemo(ngabors, internalRotation)
% GarboriumDemo([ngabors=200] [, internalRotation=0]) -- 귀여운 작은 gabor 패치들로 가득한 수족관!
%
% 이 데모는 Screen('DrawTextures') 명령으로 비슷한 이미지를 대량으로
% 빠르게 그리는 방법을 보여 줍니다. 여기서는 위치, 크기, 방향이 각각 다른
% Gabor 패치를 사용합니다. 또한 alpha blending과 Psychtoolbox 이미징
% 파이프라인을 이용해 이미지 패치를 수학적으로 정확하게 빠르게
% 선형 중첩(superposition)하는 방법도 보여 줍니다. Matlab에서 큰 이미지를
% 미리 계산한 뒤 텍스처로 그려도 올바른 중첩을 얻을 수 있지만,
% alpha blending을 사용하면 계산을 그래픽 하드웨어로 넘길 수 있어
% 경우에 따라 100배 이상 빠른 속도를 낼 수 있습니다!
%
% 이 데모는 각각 무작위 방향으로 움직이는 귀여운 gabor 패치들이 모인
% "수족관"을 보여 줍니다. 가끔 gabor들이 서로 겹치는데, 그때는
% 선형 중첩된 모습을 볼 수 있습니다.
%
% 애니메이션의 각 프레임에는 'ngabors'개의 패치가 들어가며, ngabors의
% 기본값은 200입니다. 그래픽 하드웨어와 CPU에 부담을 주고 싶다면 첫 번째
% 선택적 매개변수인 'ngabors'로 패치 수를 바꿔 보세요.
%
% 보통은 gabor 패치 전체가 통째로 회전하지만, 내부 텍스처 회전(internal
% texture rotation)이라는 다른 회전 방식도 있습니다(코드 주석 참고).
% 두 번째 선택적 인수 'internalRotation'을 1로 설정하면 선택할 수 있습니다.
%
% 키보드의 아무 키나 누르면 데모를 종료할 수 있습니다.
%
% 이 데모는 부동소수점 프레임버퍼를 지원하는 최신 그래픽 하드웨어가
% 필요합니다: ATI Radeon X1000 이상, NVidia GeForce 6000 이상.

% History:
% 07/08/2007 Written (MK).
% 05/18/2008 Rewritten, beautified, adapted to current PTB (MK).

% PTB-3가 올바르게 설치되어 동작하는지 확인합니다. 아니면 중단합니다.
AssertOpenGL;

% gabor 패치 수가 주어지지 않으면 200으로 설정합니다:
if nargin < 1 || isempty(ngabors)
    ngabors = 200;
end

fprintf('Will draw %i gabor patches per frame.\n', ngabors);

if nargin < 2 || isempty(internalRotation)
    internalRotation = 0;
end

% 출력 창으로 사용할 화면 중 id가 가장 큰 화면을 선택합니다:
screenid = max(Screen('Screens'));

% 회색 배경의 전체 화면 창을 엽니다. 하드웨어가 지원하면서 alpha-blending이
% 활성화된 경우 이미징 파이프라인을 통해 32bpc 부동소수점 프레임버퍼를
% 활성화합니다. 그렇지 않으면 16bpc 정밀도 프레임버퍼와 alpha-blending을
% 함께 사용합니다. 겹치는 gabor를 자연스럽게 중첩하려면 여기서
% alpha-blending이 필요합니다. 그래픽 하드웨어가 이를 전혀 지원하지 못하면
% 데모가 중단됩니다.
PsychImaging('PrepareConfiguration');
PsychImaging('AddTask', 'General', 'FloatingPoint32BitIfPossible');
[win winRect] = PsychImaging('OpenWindow', screenid, 128);

% 창 크기를 픽셀 단위로 가져옵니다. 움직이는 gabor가 보이는 화면 영역을
% 벗어나지 않게 하려면 나중에 필요합니다:
[w, h] = RectSize(winRect);

% 프레임 지속 시간을 조회합니다. 일정한 프레임 속도의 애니메이션에서
% 'Flip' 타이밍을 맞추기 위해 나중에 사용합니다:
ifi = Screen('GetFlipInterval', win);

% alpha-blending을 활성화하고, alpha 가중치가 적용된 소스를 선형 중첩하는
% 데 사용할 블렌드 방정식으로 설정합니다. 이렇게 하면 gabor 패치들이
% 겹칠 때 수학적으로 정확하게 선형 중첩할 수 있습니다. alpha 가중치가
% 적용된 소스란 'DrawTextures'의 'globalAlpha' 매개변수로 그려지는 패치의
% 각 픽셀 강도를 프레임버퍼 이미지에 합성되기 전에 조절할 수 있다는 뜻이며,
% 즉 패치별 전역 대비 값을 지정할 수 있습니다:
Screen('BlendFunction', win, GL_SRC_ALPHA, GL_ONE);

% 기본 크기가 65 x 65 픽셀인 표준 gabor 패치를 정의합니다. si는 원하는
% 크기의 절반입니다. 나중에 'DrawTextures' 명령이 이 패치를 키우거나 줄여서
% 원하는 다양한 크기의 패치를 그립니다. 리샘플링 아티팩트를 피하려면
% 표준 패치의 크기를 원하는 패치 크기들의 평균 정도로 잡거나, 아니면 가장
% 큰 크기로 잡는 것이 좋습니다. bilinear 필터링으로 축소하는 것은
% 자연스러운 작업으로 정보를 아티팩트 없이 버리기만 하면 되지만,
% 해상도가 너무 낮은 패치를 확대하면 아티팩트가 생깁니다. 없는 구조
% 정보를 만들어 낼 수는 없으니 가장 보기 싫은 아티팩트만 숨기려고
% 해 보세요:
si = 32;

% 'internalRotation'은 그려지는 각 패치의 사각형 영역 안에서 gabor 패치를
% 회전시킵니다. 즉 텍스처가 각 대상 패치 사각형에 대해 "내부적으로"
% 회전합니다. 기본 설정은 대상 패치 사각형 전체를 중심을 축으로
% 회전시키는 것입니다. 취향에 맞는 쪽을 쓰세요...
if internalRotation
    % 내부 회전 시 샘플링되는 텍스처의 테두리 아티팩트를 막으려면
    % 패치를 sqrt(2)배 더 크게 만들어야 합니다:
    s = ceil(si * sqrt(2));
else
    s = si;
end

if 1
    % 적절한 부호를 가지는 Matlab 그레이스케일 행렬 'm'로 Gabor 패치를
    % 정의합니다. m에서 0은 해당 픽셀 위치의 대비가 0임을 뜻합니다.
    % 미려한 코드로 쓸 수 있는데도 엉성하게 잘라 붙여 넣은 코드입니다 ;-)
    res = 2*[s s];
    phase = 0;
    sc = 5;
    freq = 0.05;
    tilt = 0;
    contrast = 5;
    x=res(1)/2;
    y=res(2)/2;
    sf = freq;
    [gab_x gab_y] = meshgrid(0:(res(1)-1), 0:(res(2)-1));
    a=cos(deg2rad(tilt))*sf*360;
    b=sin(deg2rad(tilt))*sf*360;
    multConst=1/(sqrt(2*pi)*sc);
    x_factor=-1*(gab_x-x).^2;
    y_factor=-1*(gab_y-y).^2;
    sinWave=sin(deg2rad(a*(gab_x - x) + b*(gab_y - y)+phase));
    varScale=2*sc^2;
    m=contrast*(multConst*exp(x_factor/varScale+y_factor/varScale).*sinWave)';
else
    % 예전 방식: 대비가 꽤 강한 사인 격자:
    [x,y]=meshgrid(-s:s, -s:s);
    angle=0*pi/180; % 30도 방향.
    f=0.1*2*pi; % 사이클/픽셀
    a=cos(angle)*f;
    b=sin(angle)*f;
    m=sin(a*x+b*y);
end

% gabor 행렬로 그릴 수 있는 텍스처를 만듭니다. 'floatprecision' 플래그를
% 2로 설정했으므로 내부적으로 32비트 부동소수점 정밀도와 부호를 가진
% 형태로 저장됩니다. 덕분에 패치의 양(+)과 음(-) "반쪽 로브" 모두에서
% 사실상 800만(23비트) 단계의 대비 표현이 가능합니다. 어떤 디스플레이
% 시스템에도 충분하고도 남는 정밀도입니다:
gabortex=Screen('MakeTexture', win, m, [], [], 2);

% 대상 사각형 배열을 미리 할당합니다.
% 이 배열은 첫 번째로 그릴 자극 프레임의 gabor 패치 초기 방향, 크기,
% 위치도 함께 정의합니다:
texrect = Screen('Rect', gabortex);
inrect = repmat(texrect', 1, ngabors);

dstRects = zeros(4, ngabors);
for i=1:ngabors
    scale(i) = 2*(0.1 + 0.9 * randn);
    dstRects(:, i) = CenterRectOnPoint(texrect * scale(i), rand * w, rand * h)';
end

% 회전 각도 배열을 미리 할당합니다:
rotAngles = rand(1, ngabors) * 360;

% internalRotation을 사용하면 텍스처 소스 사각형 'srcRect'의 크기를
% 명시적으로 지정해야 합니다. 텍스처 자체 크기와 정확히 같았을 기본
% 크기에서 조금 달라지기 때문입니다. 또한 'DrawTextures'에 선택적
% 'sflags' 매개변수를 지정해 내부 회전을 사용하라고 알려 주어야 합니다:
if internalRotation
    sflags = kPsychUseTextureMatrixForRotation;
    srcRect = CenterRect([0 0 (2*si+1) (2*si+1)], Screen('Rect', gabortex));
else
    sflags = 0;
    srcRect = [];
end

% 애니메이션 루프를 시작하기 전에 VBL에 맞춰 동기화합니다.
vbl = Screen('Flip', win);
tstart = vbl;
count = 0;

% 애니메이션 루프: 아무 키나 누를 때까지 실행합니다:
while ~KbCheck
    % 1단계: 이전 루프 반복에서 계산한 위치와 방향으로 모든 gabor 패치를
    % 한 번에 그립니다. 여기서는 'globalAlpha'를, 즉 대비를 0.5로 고정합니다.
    % 이는 표시 가능한 범위의 50%입니다. 실제로는 위의 행렬 'm'에 정의된
    % gabor 자체 대비에 따라 0.5보다 낮습니다.
    Screen('DrawTextures', win, gabortex, srcRect, dstRects, rotAngles, [], 0.5, [], [], sflags);
    
    % 그리기 작업이 끝났다고 표시해 GPU가 그리기를 수행하는 동안 다음
    % 애니메이션 프레임의 매개변수를 계산할 수 있게 합니다. 이 명령이
    % 꼭 필요한 것은 아니지만 약간의 추가 속도 향상을 줄 수 있습니다.
    % CPU가 Matlab에서 새 자극 매개변수를 계산하는 동안 GPU가 이번
    % 프레임의 자극을 그릴 수 있기 때문입니다. 시스템과 코드에 따라
    % 효과가 크거나 작거나 아예 없을 수도 있지만, 성능이 나빠지는
    % 경우는 드뭅니다...
    Screen('DrawingFinished', win);
    
    % 다음 프레임의 위치와 방향을 계산합니다. 이 코드는 벡터화되어
    % 있지만 더 최적화할 여지도 있습니다. 실제로 최신 그래픽
    % 하드웨어에서 이 데모의 애니메이션 루프는 자극을 그리는 작업이
    % 아니라 이 몇 줄의 Matlab 코드가 주된 속도 병목입니다. 여기서
    % 작성한 데모는 CPU에 병목이 있어, 주 프로세서의 속도에 따라
    % 속도가 제한됩니다.

    % 다음 프레임에서 각 패치의 새 무작위 방향을 계산합니다:
    rotAngles = rotAngles + 1 * randn(1, ngabors);
    
    % 모든 패치의 중심을 계산한 뒤 새 이동 방향 'rotAngles'로
    % 이동시키고, mod() 연산자로 창 표시 영역을 벗어나지 않게 합니다.
    % 이때 RectCenter와 CenterRectOnPoint 대신 RectCenterd와
    % CenterRectOnPointd를 써야 하는 것이 중요합니다. 앞의 것들은
    % 모든 결과를 정수 픽셀 위치로 반올림해 움직임이 이상하고
    % 끊겨 보이기 때문입니다. 또한 이 루틴들은 속도를 위해 내부적으로
    % 벡터화되어 있으므로 모든 행렬과 벡터를 올바른 형식으로 넘기는
    % 것도 중요합니다.
    [x y] = RectCenterd(dstRects);
    x = mod(x + cos(rotAngles/360*2*pi), w);
    y = mod(y + sin(rotAngles/360*2*pi), h);

    % '패치별' 크기와 새 중심 위치 (x,y)가 주어지면 각 패치의 대상
    % 사각형 dstRects를 다시 계산합니다:
    dstRects = CenterRectOnPointd(inrect .* repmat(scale,4,1), x, y);
    
    % 끝났습니다. 마지막 'Flip' 이후 한 번의 화면 갱신을 기다려
    % 화면을 매 화면 갱신 주기마다 갱신해 봅니다.
    % 이는 Screen('Flip', win); 과 같은 효과이지만,
    % 명시적인 'when' 마감 시각을 주면 PTB 내부의 프레임 스킵
    % 감지기가 더 정확하게 동작해 스크립트 끝에서 마감 시각을
    % 놓친 것에 대한 더 의미 있는 보고를 해 줍니다. 이 데모에는
    % 중요하지 않지만 혹시 몰라 넣어 두었습니다 ;-)
    vbl = Screen('Flip', win, vbl + 0.5 * ifi);

 % 다음 루프 반복...
    count = count + 1;
end

% 완료. 종료 타임스탬프를 얻고 자극을 끄기 위해 마지막으로 한 번 더
% Flip합니다:
vbl = Screen('Flip', win);

% 통계를 출력합니다:
count
avgfps = count / (vbl - tstart)

% 전체 화면 창을 닫고 모든 리소스를 해제합니다:
sca;

% 완료.
return;

% 작은 도우미 함수: 도(degrees)를 라디안(radians)으로 변환하며,
% 오래된 Matlab 버전과의 하위 호환성을 위해 포함했습니다:
function radians = deg2rad(degrees)
    radians = degrees * pi / 180;
return
