function ProceduralGarboriumDemo(ngabors)
% ProceduralGarboriumDemo([ngabors=200]) -- 귀여운 절차적 gabor 패치들로 가득한 수족관!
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
% 또한 이 데모는 Matlab 안에서 대표적인 gabor 패치 이미지를 미리 계산하는
% 대신, 절차적 셰이딩(procedural shading)으로 gabor 패치를 즉석에서 계산하는
% 방법을 보여 줍니다. CreateProceduralGabor() 명령으로 이런 절차적 gabor를
% 생성한 뒤, 일반적인 'DrawTexture' 또는 'DrawTextures' 텍스처 그리기 명령으로
% 그릴 수 있습니다. 하지만 이 gabor 패치는 일반 텍스처와 같은 이미지가
% 아닙니다. 대신 매 그리기 작업마다 소위 GLSL 셰이더 프로그램이 계산합니다.
% 즉, gabor 공식이 빠른 그래픽 카드 안에서 실시간으로 평가됩니다.
%
% 이 방법은 표준 텍스처 기반 방법(GarboriumDemo에서 보여 주는 방식)에 비해
% 몇 가지 장점이 있습니다:
%
% - GPU는 이런 작업을 매우 빠르게 처리하므로 최신 GPU에서는 이 방법이 훨씬
% 빠릅니다. 특히 큰 패치에서 그러하며, 더 높은 재생 빈도도 가능합니다.
%
% - 공식이 출력 픽셀마다 실시간으로 평가되므로 gabor의 크기와 관계없이
% 리샘플링 아티팩트가 없습니다.
%
% - 관심 있는 자극 매개변수를 모두 그때그때 바꿀 수 있습니다. 즉, 매 다시
% 그리기 주기마다 각 패치의 대비(contrast), 종횡비(aspect ratio), 공간
% 상수(spatial constant), 주파수(frequency), 위상(phase), 방향(orientation)
% 등을 행렬을 다시 계산할 필요 없이 속도 손해도 없이 바꿀 수 있습니다.
%
% 이 방법의 단점은 비교적 최신 그래픽 하드웨어(GPU)가 필요하다는 점과,
% 자극 정의 공식을 GLSL 언어의 셰이더 프로그램으로 구현해야 한다는 점입니다.
% GLSL은 간단하고 쉬운 Matlab 언어보다 사용하기 어렵고 프로그래밍 오류에도
% 관대하지 않습니다. 따라서 미리 정의된 기본 도형(primitive) 집합으로
% 제한되거나, 학습 난이도가 꽤 높을 수 있습니다. 현재 PTB는 이런 자극을
% 여러 가지 제공합니다(자세한 내용은 CreateProcedural* 계열 함수 참고).
%
% 이 데모는 각각 무작위 방향으로 움직이는 귀여운 gabor 패치들이 모인
% "수족관"을 보여 줍니다. 가끔 gabor들이 서로 교차하는데, 그때는 그들의
% 선형 중첩을 볼 수 있습니다. gabor들은 또한 위상을 이동하고 맥동(종횡비
% 변조)하면서 더 생동감 있게 보이며, 물론 실행 중에 관심 자극 매개변수를
% 바꾸는 방법도 보여 줍니다.
%
% 애니메이션의 각 프레임에는 'ngabors'개의 패치가 들어가며, ngabors의
% 기본값은 200입니다. 그래픽 하드웨어와 CPU에 부담을 주고 싶다면 첫 번째
% 선택적 매개변수 'ngabors'로 패치 수를 바꿔 보세요.
%
% 키보드의 아무 키나 누르면 데모를 종료할 수 있습니다.
%
% 이 데모는 부동소수점 프레임버퍼를 지원하는 최신 그래픽 하드웨어가
% 필요합니다: ATI Radeon X1000 이상, NVidia GeForce 6000 이상.

% History:
% 07/08/2007 Written (MK).
% 05/18/2008 Rewritten, beautified, adapted to current PTB (MK).
% 11/24/2014 Add support for gaussian blobs (CreateProceduralGaussBlob()) (MK).
% 11/04/2020 Add Priority() to speed up drawing a bit (IMA).

% 기본값과 단위 색상 범위를 설정합니다:
PsychDefaultSetup(2);

% 패치 수가 주어지지 않으면 gabor 패치 수를 200으로 설정합니다:
if nargin < 1 || isempty(ngabors)
    ngabors = 200;
end

fprintf('Will draw %i gabor patches, and %i gaussian blobs per frame.\n', ngabors, ngabors);

% 출력 창으로 사용할 화면 중 가장 큰 id의 화면을 선택합니다:
screenid = max(Screen('Screens'));

% 회색 배경의 전체 화면 onscreen 창을 엽니다. 하드웨어에서 alpha blending이
% 활성화된 상태로 가능하다면 이미징 파이프라인을 통해 32bpc 부동소수점
% 프레임버퍼를 활성화합니다. 그렇지 않으면 16bpc 정밀도 프레임버퍼와
% alpha blending을 함께 사용합니다. 겹치는 gabor들의 멋진 중첩을 구현하려면
% 여기서 alpha blending이 필요합니다. 그래픽 하드웨어가 이 중 어느 것도
% 지원하지 않으면 데모는 중단됩니다.
PsychImaging('PrepareConfiguration');
PsychImaging('AddTask', 'General', 'FloatingPoint32BitIfPossible');
[win winRect] = PsychImaging('OpenWindow', screenid, 0.5);

% 창 크기를 픽셀 단위로 가져옵니다. 움직이는 gabor들이 화면의 보이는 영역을
% 벗어나지 않도록 하기 위해 나중에 필요합니다:
[w, h] = RectSize(winRect);

% 프레임 지속 시간을 조회합니다. 나중에 일정한 프레임률의 애니메이션에서
% 'Flip'의 타이밍을 맞추기 위해 사용합니다:
ifi = Screen('GetFlipInterval', win);

% alpha blending을 활성화하고, 선형 가산 중첩에 사용할 수 있는 혼합 방정식
% (blend equation)으로 설정합니다. 이렇게 하면 gabor 패치들이 겹칠 때
% 수학적으로 올바르게 선형 중첩할 수 있습니다. alpha 가중 소스란
% 'DrawTextures'의 'globalAlpha' 매개변수로 그려지는 패치의 각 픽셀 세기를
% 프레임버퍼 이미지에 중첩하기 전에 조절할 수 있다는 뜻입니다. 즉, 패치별
% 전역 대비(contrast) 값을 지정할 수 있습니다:
Screen('BlendFunction', win, GL_ONE, GL_ONE);

% 기본 크기 65 x 65 픽셀의 대표 gabor 패치를 정의합니다. si는 원하는 크기의
% 절반입니다. 나중에 'DrawTextures' 명령이 이 패치를 간단히 확대/축소해
% 서로 다른 원하는 크기의 개별 패치를 그립니다:
si = 32;

% 지원 영역(support)의 크기를 픽셀 단위로 계산하며 si에서 파생됩니다:
tw = 2*si+1;
th = 2*si+1;

% gabor들의 초기 매개변수입니다:

% 기저 사인 격자(sine grating)의 위상(도 단위):
phase = 0;
% 지수 "껍질(hull)"의 공간 상수:
sc = 10.0;
% 사인 격자의 주파수:
freq = .05;
% 격자의 대비(contrast):
contrast = 10;
% 가로 대 세로의 종횡비:
aspectratio = 1.0;

% 모든 'ngabors'개 패치가 동일하게 시작하도록 명세 행렬을 초기화합니다:
mypars = repmat([phase+180, freq, sc, contrast, aspectratio, 0, 0, 0]', 1, ngabors);
myblobpars = repmat([contrast, sc, aspectratio, 0]', 1, ngabors);

% 지원 영역이 tw x th 픽셀이고 'nonsymetric' 플래그가 1인(== 종횡비를
% 실행 중에 바꿀 수 있는) gabor를 위한 절차적 gabor 텍스처를 만듭니다:
gabortex = CreateProceduralGabor(win, tw, th, 1);

% 다양성을 위해 몇 개의 gaussian blob도 마찬가지로 만듭니다. 잘림
% 아티팩트를 피하려면 여기서 더 큰 수학적 지원 영역(tw * 2, th * 2)이
% 필요합니다:
blobtex = CreateProceduralGaussBlob(win, tw * 2, th * 2);

% 더 빠르게 그리기 위해 우선순위를 높입니다:
Priority(MaxPriority(win));

% 아래 벤치마크 실행을 위해 그래픽 하드웨어가 준비되었는지 확인하고,
% 벤치마크 루프 안에서 일회성 초기 설정 작업이 일어나지 않도록 gabor와
% blob을 한 번 그려 봅니다. 'kPsychDontDoRotation' 플래그는 'DrawTexture'에게
% 내장 텍스처 회전 코드를 적용하지 말고 회전 각도를 'gabortex' 셰이더에
% 그대로 넘기라고 알려 줍니다. 셰이더는 자기 목적에 맞게 최적화된 자체 회전
% 코드를 구현합니다. phase, sc 등과 같은 추가 자극 매개변수는
% 'auxParameters' 벡터로 'DrawTexture'에 전달되며, 이 벡터는 셰이더로 그대로
% 전달됩니다. 기술적인 이유로 이 벡터는 항상 4의 배수 개의 요소를 포함해야
% 하므로, 끝에 0 요소 세 개를 채워 8개 요소가 되게 합니다.
Screen('DrawTexture', win, gabortex, [], [], [], [], [], [], [], kPsychDontDoRotation, [phase, freq, sc, contrast, aspectratio, 0, 0, 0]);
Screen('DrawTexture', win, blobtex, [], [], [], [], [], [], [], kPsychDontDoRotation, [contrast, sc, aspectratio, 0]);

% 대상 사각형(destination rectangle) 배열을 미리 할당합니다.
% 이는 맨 처음 그려질 자극 프레임의 초기 gabor 패치 방향, 크기,
% 위치도 함께 정의합니다:
texrect = Screen('Rect', gabortex);
inrect = repmat(texrect', 1, ngabors);

scale = zeros(1, ngabors);
dstRects = zeros(4, ngabors);
dstRects2 = dstRects;
for i=1:ngabors
    scale(i) = 1*(0.1 + 0.9 * randn);
    dstRects(:, i) = CenterRectOnPoint(texrect * scale(i), rand * w, rand * h)';
    dstRects2(:, i) = CenterRectOnPoint(texrect * scale(i), rand * w, rand * h)';
end

% 회전 각도 배열을 미리 할당합니다:
rotAngles = rand(1, ngabors) * 360;

% 애니메이션 루프 시작 시 VBL에 맞춰 동기화합니다.
vbl = Screen('Flip', win);
tstart = vbl;
count = 0;

% 애니메이션 루프: 아무 키나 누를 때까지 실행합니다:
while ~KbCheck
    % 1단계: 이전 루프 반복에서 계산된 위치, 방향, 자극 매개변수 'mypars'로
    % 모든 gabor 패치를 일괄적으로(Batch-Draw) 그립니다:
    Screen('DrawTextures', win, gabortex, [], dstRects, rotAngles, [], [], [], [], kPsychDontDoRotation, mypars);
    
    % gaussian blob들도 마찬가지로 그립니다:
    Screen('DrawTextures', win, blobtex, [], dstRects2, rotAngles, [], [], [], [], kPsychDontDoRotation, myblobpars);

    % 그리기 작업이 끝났다고 표시해, GPU가 그리기 작업을 하는 동안 우리가
    % 다음 애니메이션 프레임의 갱신된 매개변수를 계산할 수 있게 합니다.
    % 이 명령이 꼭 필요한 것은 아니지만, CPU가 Matlab에서 새 자극 매개변수를
    % 계산하는 동안 GPU가 이번 프레임의 자극을 그릴 수 있어 약간의 추가적인
    % 속도 향상을 줄 수 있습니다. 시스템과 코드에 따라 더 도움이 되기도 하고
    % 덜 도움이 되거나 전혀 도움이 되지 않기도 하지만, 성능이 나빠지는 경우는
    % 드뭅니다...
    Screen('DrawingFinished', win);
    
    % 다음 프레임의 갱신된 위치와 방향을 계산합니다. 이 코드는 벡터화되어
    % 있지만 아마 더 최적화할 수 있을 것입니다. 실제로 최신 그래픽 하드웨어
    % 에서 이 데모 애니메이션 루프의 주된 속도 병목은 자극을 실제로 그리는
    % 것이 아니라 이 몇 줄의 Matlab 코드입니다. 여기 작성된 데모는 CPU에
    % 묶여 있어(main processor의 속도로 제한됨) 있습니다.

    % 다음 프레임에서 각 패치의 새 무작위 방향을 계산합니다:
    rotAngles = rotAngles + 1 * randn(1, ngabors);
    
    % 다시 그릴 때마다 각 gabor의 위상 이동을 10도씩 증가시킵니다:
    mypars(1,:) = mypars(1,:) + 10;
    
    % 사인파 시간 곡선으로 각 gabor의 종횡비를 "맥동"시킵니다:
    mypars(5,:) = 1.0 + 0.25 * sin(count*0.1);
    myblobpars(3,:) = 1.0 + 0.25 * sin(count*0.1);

    % 모든 패치의 중심을 계산한 뒤 새 운동 방향 'rotAngles'로 이동시키고,
    % mod() 연산자로 창 표시 영역을 벗어나지 않도록 합니다. RectCenter와
    % CenterRectOnPoint 대신 RectCenterd와 CenterRectOnPointd를 사용하는 것이
    % 중요한데, 전자는 모든 결과를 정수 픽셀 위치로 반올림해 움직임이
    % 어색하고 덜컹거리게 만들기 때문입니다. 또한 이 루틴들은 내부적으로
    % 더 빠른 속도를 위해 벡터화되어 있으므로 모든 행렬과 벡터를 올바른
    % 형식으로 입력하는 것도 중요합니다.
    [x y] = RectCenterd(dstRects);
    x = mod(x + 0.33 * cos(rotAngles/360*2*pi), w);
    y = mod(y - 0.33 * sin(rotAngles/360*2*pi), h);

    % '패치별' 크기와 새 중심 위치 (x,y)를 이용해 각 패치의 대상 사각형
    % dstRects를 다시 계산합니다:
    dstRects = CenterRectOnPointd(inrect .* repmat(scale,4,1), x, y);

    % 끝났습니다. 마지막 'Flip'에서 한 비디오 리프레시 뒤에 한 번 뒤집습니다.
    % 즉, 가능하면 매 비디오 리프레시 주기마다 디스플레이를 갱신하도록
    % 시도합니다. 이는 Screen('Flip', win);과 같지만, 명시적인 'when' 마감
    % 시각을 제공하면 PTB 내부의 프레임 건너뛰기 감지기가 더 정확하게
    % 동작하고 스크립트 끝에서 놓친 마감 시각을 더 의미 있게 보고할 수
    % 있습니다. 이 데모에는 중요하지 않지만, 혹시 몰라서 적어 둡니다 ;-)
    vbl = Screen('Flip', win, vbl + 0.5 * ifi);

    % 다음 루프 반복...
    count = count + 1;
end

% 끝났습니다. 종료 타임스탬프를 얻고 자극을 끄기 위해 마지막으로 한 번
% 뒤집습니다:
vbl = Screen('Flip', win);
Priority(0);

% 통계를 출력합니다:
count
avgfps = count / (vbl - tstart)

% onscreen 창을 닫고 모든 리소스를 해제합니다:
sca;

% 끝.
return;

% 작은 도우미 함수: 도를 라디안으로 변환하며, 구버전 Matlab과의
% 하위 호환성을 위해 포함합니다:
function radians = deg2rad(degrees)
    radians = degrees * pi / 180;
return
