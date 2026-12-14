function ProceduralSmoothedDiscsDemo(ndiscs)
% ProceduralSmoothedDiscsDemo([ndiscs=200]) -- 원반(disc)이 가득한 수족관!
%
% 이 데모는 Screen('DrawTextures') 명령으로 비슷한 이미지 여러 개를
% 빠르게 그리는 방법을 보여 줍니다. 여기서는 가장자리가 부드러운
% 원반(disc)을 사용합니다.

% History:
% 12/12/2017 modified from ProceduralGarboriumDemo (Ian Andolina)
% 24/04/2018 add per-disc alpha parameter to demo (Junxiang Luo & Ian Andolina)

% 기본값과 단위 색상 범위를 설정합니다:
PsychDefaultSetup(2);

% 이 짧은 데모에서는 sync test를 비활성화합니다:
oldSyncLevel = Screen('Preference', 'SkipSyncTests', 2);


% ndiscs를 따로 지정하지 않으면 그려질 원반 개수를 200개로 설정합니다:
if nargin < 1 || isempty(ndiscs)
    ndiscs = 200;
end

fprintf('Will draw %i smoothed aperture discs per frame.\n', ndiscs);

% ID가 가장 큰 화면, 즉 보조 디스플레이를 출력 창으로 선택합니다:
screenid = max(Screen('Screens'));

% 회색 배경의 전체 화면 onscreen 창을 엽니다. 그래픽 하드웨어가
% 지원한다면 imaging pipeline을 통해 alpha-blending을 켠 상태로 32bpc
% 부동소수점 framebuffer를 활성화합니다. 그렇지 않으면 16bpc 정밀도의
% framebuffer를 alpha-blending과 함께 사용합니다. 원반들이 겹칠 때
% 자연스럽게 겹쳐 보이도록 여기서는 alpha-blending이 필요합니다.
% 그래픽 하드웨어가 이를 전혀 지원하지 못하면 데모는 중단됩니다.
PsychImaging('PrepareConfiguration');
PsychImaging('AddTask', 'General', 'FloatingPoint32BitIfPossible');
[win, winRect] = PsychImaging('OpenWindow', screenid, 0.5);

% 창 크기를 pixel 단위로 가져옵니다. 움직이는 원반이 화면의 보이는
% 영역 밖으로 벗어나지 않도록 나중에 사용합니다:
[width, height] = RectSize(winRect);

% 프레임 지속시간을 조회합니다. 나중에 일정한 프레임률의 애니메이션에서
% 'Flip' 시점을 맞추기 위해 사용합니다:
ifi = Screen('GetFlipInterval', win);

% alpha-blending 활성화
Screen('BlendFunction', win, 'GL_SRC_ALPHA', 'GL_ONE_MINUS_SRC_ALPHA');

% 기본 x + y 크기
virtualSize = 128;
% 원반 가장자리의 반지름
radius = virtualSize / 2;
% pixel 단위의 smoothing sigma
sigma = 33;
% 원반 가장자리 smoothing에 alpha channel을 사용할까요?
useAlpha = true;
% smoothing 방식: cosine (0), smoothstep (1), inverse smoothstep (2)
smoothMethod = 1;

% 절차적 원반(procedural disc) Texture 만들기
disctexture = CreateProceduralSmoothedDisc(win, virtualSize, virtualSize, [0 0 0 0], radius, sigma, ...
                                           useAlpha, smoothMethod);

% 목적지 사각형(destination rectangle) 배열을 미리 할당합니다:
texrect = Screen('Rect', disctexture);
inrect = repmat(texrect', 1, ndiscs);

dstRects = zeros(4, ndiscs);
scale = zeros(1,ndiscs);
for i=1:ndiscs
    scale(i) = 0.5 + 0.5 * abs(randn);
    dstRects(:, i) = CenterRectOnPointd(texrect * scale(i), rand * width, rand * height)';
end

% 회전 각도 배열을 미리 할당합니다:
rotAngles = rand(1, ndiscs) * 360;

% 원반마다 무작위 색상을 만듭니다
colours = rand(ndiscs,4)';
myAlphas = colours(4,:);

% 애니메이션 루프를 시작하기 전에 먼저 VBL에 동기화합니다.
count = 0;
vbl = Screen('Flip', win);
tstart = vbl;

% 애니메이션 루프: 아무 키나 누를 때까지 실행합니다:
while ~KbCheck
    % 1단계: 위치(dstRects), 방향(rotAngles), 색상(colours) 및
    % 자극 파라미터 'discParameters'를 사용해 모든 원반을 한 번에
    % 그립니다(batch draw).
    Screen('DrawTextures', win, disctexture, [], dstRects, rotAngles, [], [], colours);

    % 그리기 작업이 끝났음을 표시하여, GPU가 그리기를 하는 동안
    % 다음 애니메이션 프레임용 파라미터를 계산할 수 있게 합니다.
    % 이 명령이 반드시 필요한 것은 아니지만 약간의 추가 속도 향상을
    % 얻을 수 있습니다. GPU가 이 프레임의 자극을 그리는 동안 CPU가
    % Matlab에서 새 자극 파라미터를 계산할 수 있기 때문입니다.
    % 시스템과 코드에 따라 도움이 될 때도, 덜 될 때도, 전혀 안 될
    % 때도 있지만 성능이 나빠지는 경우는 드뭅니다...
    Screen('DrawingFinished', win);

    % 다음 프레임을 위해 원반별 alpha 값과 위치를 갱신해 계산합니다.
    % 이 코드는 벡터화되어 있지만 더 최적화할 여지도 있습니다.
    % 실제로 최신 그래픽 하드웨어에서 이 데모의 애니메이션 루프를
    % 느리게 만드는 주된 병목은 자극 자체를 그리는 것이 아니라
    % 이 몇 줄의 Matlab 코드입니다. 여기서는 CPU의 처리 속도에
    % 의해 제한되는 CPU bound 데모입니다.

    % 원반별 새 alpha 값 계산
    colours(4,:) = (1+sin(myAlphas*100-200 + count*0.05))/2;

    % 방향을 약간씩 바꿉니다
    rotAngles = rotAngles + 10 * randn(1, ndiscs);

    % 모든 patch의 중심을 계산한 다음, 이동 방향 'rotAngles'로
    % 이동시킵니다. 창 표시 영역을 벗어나지 않도록 mod() 연산자를
    % 사용합니다. 여기서는 RectCenter와 CenterRectOnPoint 대신
    % RectCenterd와 CenterRectOnPointd를 사용하는 것이 중요합니다.
    % 전자는 결과를 정수 pixel 위치로 반올림하기 때문에 움직임이
    % 어색하고 끊겨 보이게 됩니다. 또한 이 루틴들은 내부적으로
    % 더 빠른 속도를 위해 벡터화되어 있으므로 모든 행렬과 벡터를
    % 올바른 형식으로 넘겨주는 것이 중요합니다.
    [x, y] = RectCenterd(dstRects);
    x = mod(x + 3.33 * cos(rotAngles/360*2*pi), width);
    y = mod(y - 3.33 * sin(rotAngles/360*2*pi), height);

    % patch별 scale과 새 중심 위치 (x,y)를 바탕으로 각 patch의
    % dstRects 목적지 사각형을 다시 계산합니다:
    dstRects = CenterRectOnPointd(inrect .* repmat(scale,4,1), x, y);

    % 끝났습니다. 마지막 'Flip' 후 한 번의 비디오 refresh 뒤에 Flip을
    % 수행합니다. 즉 가능하다면 매 비디오 refresh 주기마다 화면을
    % 갱신하려고 합니다.
    % 이는 Screen('Flip', win);과 같지만,
    % 명시적으로 'when' 마감 시각을 지정하면 PTB 내부의 frame-skip
    % 검출기가 더 정확하게 동작하여 스크립트 끝에서 놓친 마감 시각을
    % 더 의미 있게 보고해 줍니다. 이 데모에서는 중요하지 않지만
    % 혹시 몰라서 ;-) 넣어 두었습니다.
    vbl = Screen('Flip', win, vbl + 0.5 * ifi);

    count = count + 1;
end

% 마지막으로 동기화된 Flip을 수행해 이 지점에 도달했을 때 모든 그리기가
% 끝났음을 보장하고, 몇 가지 통계를 출력합니다
tend = Screen('Flip', win);
avgfps = count / (tend - tstart);
fprintf('\nPresented a total of %i frames at %.2g FPS...\n',count,avgfps);

% onscreen 창을 닫고 모든 리소스를 해제합니다:
sca;

% sync-test를 위해 이전 설정을 복원합니다:
Screen('Preference', 'SkipSyncTests', oldSyncLevel);
