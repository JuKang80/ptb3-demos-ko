function FastMaskedNoiseDemo(numRects, rectSize, scale)
% FastMaskedNoiseDemo([numRects=1][, rectSize=128][, scale=1])
%
% 노이즈 패치(noise patch)를 실시간으로 빠르게 생성하고 그리는 방법을 보여 줍니다.
% 패치는 Alpha 블렌딩을 사용해 원형 Aperture를 통해 표시됩니다.
%
% numRects = 프레임마다 생성해서 그릴 무작위 패치의 개수입니다.
%
% rectSize = 생성할 무작위 노이즈 이미지의 크기로, 가로세로 각각 rectSize
%            픽셀입니다. Psychtoolbox 노이즈 Texture의 크기이기도 합니다.
%
% scale = 그릴 때 Texture에 적용할 확대/축소 배율입니다. 예를 들어
% scale = 2로 설정하면 입력 노이즈 이미지의 가로·세로 두 배 크기의 이미지를
% 그리기 위해 각 노이즈 픽셀이 복제됩니다. 이 데모에서는 최근접 이웃
% 필터(nearest neighbour filter)가 적용됩니다. 즉 픽셀은 쌍선형 필터링되지 않고
% 그대로 복제되는데, 무작위 픽셀 값들의 통계적 독립성을 유지하려면 이 점이
% 중요합니다!
%
% 인자를 바꿔 가며 FastNoiseDemo와 성능을 비교해 보면 다음을 알 수 있습니다:
%
% - 자극을 더 큰 크기로 확대하는 것은 최신 그래픽 하드웨어에서 거의 공짜입니다.
% 따라서 원한다면 저해상도 노이즈 자극을 만들어 화면 영역의 큰 부분을 채울 수
% 있습니다.
%
% - Aperture를 그리는 것도 거의 공짜입니다. 즉 이 데모는 마스킹이 없는
% FastNoiseDemo만큼 빠르게 실행됩니다. 최신 그래픽 하드웨어가 Texture 그리기와
% Alpha 블렌딩에 매우 최적화되어 있기 때문입니다. Aperture Texture는 빠른
% 온보드 VRAM(onboard VRAM)에 캐시되어 그리기 속도를 높입니다.
%
% - 그리기 속도는 자극 이미지의 특성보다 Matlab이 새로운 무작위 점(dot) 숫자
% 행렬을 얼마나 빨리 계산하는지에 주로 제한됩니다.
%

% History:
% 4.11.2006 Written (MK).

% Psychtoolbox-3에서 실행되지 않으면 스크립트를 중단합니다:
AssertOpenGL;

% 지정하지 않은 모든 입력 인자에 기본값을 할당합니다:

if nargin < 1 || isempty(numRects)
    numRects = 1; % 기본값은 노이즈 패치 1개 그리기입니다.
end

if nargin < 2 || isempty(rectSize)
    rectSize = 128; % 기본 패치 크기는 128 x 128 노이즈 픽셀입니다.
end

if nargin < 3 || isempty(scale)
    scale = 1; % 기본값은 패치를 확대/축소하지 않습니다.
end

try
    % 번호가 가장 큰 화면을 찾습니다:
    screenid = max(Screen('Screens'));

    % 해당 화면에 전체 화면 온스크린 창을 엽니다. 배경색은 회색이고
    % 더블 버퍼링이 켜집니다. 창 핸들 'win'과 창의 크기를 정의하는
    % 사각형 'winRect'를 반환합니다.
    [win, winRect] = Screen('OpenWindow', screenid, 128);

    % 모니터 Flip 간격을 조회합니다. 디스플레이 루프의 타이밍을 맞추는 데
    % 필요합니다:
    ifi = Screen('GetFlipInterval', win);
    
    % 무작위 노이즈 패치가 그려질 목적지 사각형 위치를 계산합니다:
    
    % 'objRect'는 Matlab 노이즈 이미지 행렬의 크기 'rectSize' x 'rectSize'
    % 픽셀을 나타내는 사각형입니다:
    objRect = SetRect(0,0, rectSize, rectSize);

    % ArrangeRects는 'objRect' 복사본 'numRects'개를 만들어 'winRect' 크기의
    % 창에 보기 좋게 배열/분산시킵니다:
    dstRect = ArrangeRects(numRects, objRect, winRect);

    % 이제 모든 사각형의 크기를 조정합니다. 크기는 배율 'scale'만큼 확대됩니다:
    for i=1:numRects
        % i번째 사각형의 중심 위치 [xc,yc]를 계산합니다:
        [xc, yc] = RectCenter(dstRect(i,:));
        % 같은 위치를 중심으로 하되 픽셀 노이즈 행렬 'objRect'의 크기를 'scale'배로
        % 키운 새 사각형을 만듭니다:
        dstRect(i,:)=CenterRectOnPoint(objRect * scale, xc, yc);
    end

    % 보기 좋은 Aperture Texture를 만듭니다. 오프스크린 창도 Texture처럼
    % 쓸 수 있으므로 노이즈 Texture와 정확히 같은 크기 'objRect'의 오프스크린
    % 창을 회색 기본 배경으로 엽니다. 이렇게 하면 표준 Screen 그리기 명령으로
    % Aperture를 '그릴' 수 있습니다:
    aperture=Screen('OpenOffscreenwindow', win, 128, objRect);

    % 먼저 Aperture 원판의 Alpha 채널을 0으로 지웁니다. 이 영역에서는
    % 노이즈 자극이 비쳐 보입니다:
    Screen('FillOval', aperture, [255 255 255 0], objRect);

    % 그다음 원판 둘레에 검은 테두리를 그립니다. 이제 Alpha가 최대값,
    % 즉 불투명입니다:
    Screen('FrameOval', aperture, [0 0 0 255], objRect);

    % 그 안에 작은 초록색 불투명 고정점(fixation spot)을 그립니다:
    Screen('FillOval', aperture, [0 255 0 255], CenterRect(SetRect(0,0,10,10),objRect));
    
    % 재미 삼아 투명도 50%에서 완전 투명 사이에서 무작위로 고른 Alpha 값을
    % 가진 빨간 텍스트도 조금 넣습니다.
    Screen('TextSize', aperture, 22);
    Screen('TextStyle', aperture, 1);
    DrawFormattedText(aperture, 'Subliminal\n\nMessage', 'center', 'center', [255 0 0 (255 * 0.5 * rand)]);
    
    % Alpha 블렌딩을 켭니다. 'aperture' Texture의 Alpha 채널(투명도 채널)이
    % 올바르게 사용되도록 해 줍니다. 즉, 프레임버퍼에 새 픽셀을 그릴 때마다
    % 프레임버퍼의 새 색상은 기존 색상 값 dstcolor와 현재 그리는 색상 srccolor의
    % 가중 평균이 됩니다. 그리기 색상의 Alpha 값 srcalpha가 가중치로 사용됩니다:
    % srcalpha = alpha 값 / 255이므로, alpha 0 -> srcalpha 0.0, alpha 255
    % -> srcalpha 1.0입니다.
    %
    % newcolor = srccolor * srcalpha + dstcolor * (1-srcalpha).
    %
    % 이 블렌딩 모드를 사용하면 불투명도가 현재 펜 색상의 Alpha 값(도형 그리기)이나
    % Texture의 Alpha 채널로 조절되는 반투명 도형이나 Texture 이미지를 그릴 수
    % 있습니다. Alpha 블렌딩은 여러 방식으로 설정할 수 있습니다. 자세한 내용은
    % help PsychAlphaBlending 또는 help GL_SRC_ALPHA를 참고하세요.
    Screen('BlendFunction', win, GL_SRC_ALPHA, GL_ONE_MINUS_SRC_ALPHA);
    
    % 프레임 카운터를 0으로 초기화합니다.
    count = 0;    

    % 최초 Flip을 수행하고 수직 동기(retrace)에 맞춥니다:
    vbl = Screen('Flip', win);

    % 표시 루프 시작 시각을 기록합니다:
    tstart = vbl;

    % 10초 동안 노이즈 이미지 그리기 루프를 실행합니다.
    while vbl < (tstart + 10)
        % 'numRects'개의 노이즈 이미지를 생성해서 그립니다:
        for i=1:numRects
            % Matlab으로 'noiseimg' 노이즈 이미지 행렬을 계산합니다:
            % 평균 128, 표준편차 50인 정규 분포 노이즈로, rectSize x
            % rectSize 노이즈 픽셀 크기이며 각 픽셀은 독립적으로 계산됩니다:
            noiseimg=(50*randn(rectSize, rectSize) + 128);

            % Texture 'tex'로 변환합니다:
            tex=Screen('MakeTexture', win, noiseimg);

            % 목적지 사각형 'dstRect(i,:)'로 정의된 화면 위치에 Texture를
            % 그립니다. dstRect가 노이즈 이미지 'noiseimg'보다 크면 PTB가
            % 노이즈 이미지를 자동으로 확대합니다. 노이즈 이미지를 그릴 때
            % 'filterMode' 플래그를 0으로 설정합니다. 이렇게 하면 쌍선형 필터가
            % 꺼지고 표준 최근접 이웃 필터로 대체됩니다. 이는 노이즈 Texture에서
            % 노이즈 픽셀의 통계적 독립성을 유지하는 데 중요합니다! 기본 쌍선형
            % 필터링은 확대를 적용할 때 국소적 상관(local correlations)을 만들어
            % 냅니다:
            Screen('DrawTexture', win, tex, [], dstRect(i,:), [], 0);

            % 직사각형 노이즈 이미지 위에 특수 Aperture 이미지를 덧그립니다.
            % Aperture 이미지에서 Alpha 값이 0인(즉 투명한) 영역에는 노이즈
            % 이미지가 비쳐 보입니다:
            Screen('DrawTexture', win, aperture, [], dstRect(i,:), [], 0);
            
            % 그리기가 끝나면 노이즈 Texture를 버립니다.
            Screen('Close', tex);
        end % 다음 노이즈 이미지...
        
        % 백버퍼에 노이즈 패치 그리기가 끝나면 자극이 준비됩니다.:

        % 다음 줄의 주석을 해제하면 마지막 버퍼 스왑부터 지금까지 경과한 계산
        % 시간이 출력됩니다. 최종 자극을 만드는 데 Matlab과 그래픽 하드웨어가
        % 실제로 얼마나 많은 시간을 썼는지 보여 주는 지표입니다. 이 명령은 그래픽
        % 파이프라인의 전체 속도를 약간 떨어뜨리는 부작용이 있어 기본적으로 주석
        % 처리되어 있습니다.

        % elapsed = Screen('DrawingFinished', win, 0, 1)
        
        % 버퍼 스왑(buffer-swap)을 시작합니다.
        %
        % 여기서는 'Flip'에 대해 'vbl + 0.5*ifi' 시각 이후의 다음 수직 동기
        % 시점에 스왑하도록 요청합니다. 즉, 마지막으로 자극을 갱신한 뒤 정확히
        % 모니터 주사 간격 1회 뒤가 마감 시한입니다. Flip에 명시적인 마감 시한을
        % 주면 내부의 프레임 누락(skipped frame) 감지가 더 안정적으로 동작합니다.
        % 왜냐하면 올바른 타이밍이 어떠해야 하는지에 대한 단순한 "모델"이 생기기
        % 때문이며, 그렇지 않으면 우리가 원하는 바를 읽어 내려고(즉, 그럴듯하지만
        % 틀릴 수 있는 추측을 하려고) 해야 합니다. PTB는 이 마감 시한을 지키도록
        % 내부 동작을 최적화하려고도 합니다. 평소처럼 반환되는 vbl 값에는 수직
        % 동기에 맞춰 버퍼 스왑이 실제로 일어난 시각에 대한 좋은 추정치가
        % 담깁니다. vbl은 이후 Flip 호출의 기준선이 됩니다.
        vbl = Screen('Flip', win, vbl + 0.5*ifi);

        % 프레임 카운터를 증가시킵니다:
        count = count + 1;
    end % 다음 자극 프레임...

    % 끝났습니다. 평균 프레임 레이트를 출력합니다:
    telapsed = GetSecs - tstart
    updaterate = count / telapsed
    
    % 끝났습니다. Screen을 닫고 모든 리소스를 해제합니다:
    sca;
catch
    % 일반적인 오류 처리기: 화면을 닫고...
    sca;
    % ... 오류를 다시 던집니다.
    psychrethrow(psychlasterror);
end
