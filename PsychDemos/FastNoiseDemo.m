function FastNoiseDemo(numRects, rectSize, scale, syncToVBL, dontclear)
% FastNoiseDemo([numRects=1][, rectSize=128][, scale=1][, syncToVBL=1][, dontclear=0])
%
% 노이즈 패치(noise patch)를 실시간으로 빠르게 생성해서 그리는 방법을
% 보여 줍니다. 부하를 바꿔 가며 시스템을 벤치마크(benchmark)하는 데 활용할 수
% 있습니다. 이 데모가 마음에 들면 Alpha 블렌딩을 이용해 마스크된 자극을
% 효율적으로 그리는 방법을 보여 주는 FastMaskedNoiseDemo도 함께 살펴보세요.
%
% numRects = 프레임마다 생성해서 그릴 무작위 패치의 개수입니다.
%
% rectSize = 생성할 무작위 노이즈 이미지의 크기로, 가로세로 각각 rectSize
%            픽셀입니다. Psychtoolbox 노이즈 Texture의 크기이기도 합니다.
%
% scale = 그릴 때 Texture에 적용할 확대/축소 배율입니다. 예를 들어
% scale = 2로 설정하면 입력 노이즈 이미지의 가로·세로 두 배 크기로 그리기
% 위해 각 노이즈 픽셀을 복제합니다. 이 데모에서는 최근접 이웃
% 필터(nearest neighbour filter)를 적용합니다. 즉 픽셀을 쌍선형 필터링하지
% 않고 그대로 복제하는데, 무작위 픽셀 값들의 통계적 독립성을 유지하려면
% 이 방식이 중요합니다!
%
% syncToVBL = 1이면 버퍼 스왑(bufferswap)을 수직 동기(vertical retrace)에
% 맞춥니다. 0이면 그리기가 끝나는 즉시 스왑합니다. 0 값은 시스템 전체를
% 벤치마크할 때 유용합니다. 측정된 프레임 레이트가 모니터 주사율에 제한되지
% 않기 때문에 루프에 얼마나 여유가 남아 있는지 체감할 수 있습니다.
%
% dontclear = 1로 설정하면 Flip 후 백버퍼가 자동으로 배경색으로 지워지지
% 않습니다. 오래된 그래픽 하드웨어에서 최대 1밀리초까지 절약할 수 있습니다.
%
% 다음은 M$-Windows XP SP3에서 NVidia GeForce 7800 GTX 그래픽 카드를 장착한
% Intel Pentium-4 3.2 Ghz 머신에서의 예시 결과입니다:
%
% 256 x 256 노이즈 픽셀 패치 2개를 1에서 5 사이의 배율로 확대하면
% 100 Hz의 다시 그리기 속도가 나옵니다.
%
% 256 x 256 노이즈 픽셀 패치 1개를 1에서 5 사이의 배율로 확대하면
% 196 Hz의 다시 그리기 속도가 나옵니다.
%
% 128 x 128 노이즈 픽셀 패치 2개를 1에서 5 사이의 배율로 확대하면
% 360 - 380 Hz의 다시 그리기 속도가 나옵니다.
%
% 128 x 128 노이즈 픽셀 패치 1개를 1에서 5 사이의 배율로 확대하면
% 670 Hz의 다시 그리기 속도가 나옵니다.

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

if nargin < 4 || isempty(syncToVBL)
    syncToVBL = 1; % 기본값은 수직 동기(vertical retrace)에 맞춥니다.
end

if syncToVBL > 0
    asyncflag = 0;
else
    asyncflag = 2;
end

if nargin < 5 || isempty(dontclear)
    dontclear = 0; % 기본값은 각 버퍼 스왑 후 백버퍼를 배경색으로 지우는 것입니다.
end

if dontclear > 0
    % 값이 2이면 버퍼 스왑 후 백버퍼가 전혀 바뀌지 않습니다. 이 경우 백버퍼
    % 관리는 사용자의 책임이지만, 최대 1밀리초까지 절약할 수 있습니다.
    dontclear = 2;
end

try
    % 인덱스가 가장 큰 화면을 찾습니다:
    screenid = max(Screen('Screens'));

    % 그 화면에 전체 화면 온스크린 창을 엽니다. 배경색은 회색이고 이중 버퍼링이
    % 활성화됩니다. 창 핸들 'win'과 창 크기를 정의하는 사각형 'winRect'를
    % 반환합니다:
    [win, winRect] = Screen('OpenWindow', screenid, 128);
        
    % 무작위 노이즈 패치를 그릴 목적지 사각형 위치를 계산합니다:
    
    % 'objRect'는 MATLAB 노이즈 이미지 행렬 크기(rectSize x rectSize 픽셀)와 같은
    % 사각형입니다:
    objRect = SetRect(0,0, rectSize, rectSize);

    % ArrangeRects는 'objRect'의 복사본을 numRects개 만들어 'winRect' 크기의
    % 창 안에 보기 좋게 배열/분산합니다:
    dstRect = ArrangeRects(numRects, objRect, winRect);

    % 이제 모든 사각형을 다시 조정합니다. 크기를 'scale' 배율로 확대/축소합니다:
    for i=1:numRects
        % i번째 사각형의 중심 위치 [xc,yc]를 계산합니다:
        [xc, yc] = RectCenter(dstRect(i,:));
        % 같은 위치를 중심으로 하되, 픽셀 노이즈 행렬 'objRect' 크기의 'scale'
        % 배인 새 사각형을 만듭니다:
        dstRect(i,:)=CenterRectOnPoint(objRect * scale, xc, yc);
    end

    % 프레임 카운터를 0으로 초기화하고 시작 시각을 기록합니다:
    count = 0;    
    tstart = GetSecs;

    % 1000프레임 동안 노이즈 이미지 그리기 루프를 실행합니다:
    while count < 1000
        % numRects개의 노이즈 이미지를 생성해서 그립니다:
        for i=1:numRects
            % MATLAB으로 노이즈 이미지 행렬 noiseimg를 계산합니다:
            % 평균 128, 표준편차 50인 정규분포 노이즈를 각 픽셀마다 독립적으로
            % 계산합니다:
            noiseimg=(50*randn(rectSize, rectSize) + 128);

            % 이를 Texture 'tex'로 변환합니다:
            tex=Screen('MakeTexture', win, noiseimg);

            % 목적지 사각형 'dstRect(i,:)'로 정의된 화면 위치에 Texture를
            % 그립니다. dstRect가 노이즈 이미지 'noiseimg'보다 크면 PTB가
            % 자동으로 노이즈 이미지를 업스케일(up-scale)합니다. 노이즈
            % 이미지를 그릴 때 'filterMode' 플래그를 0으로 설정합니다. 그러면
            % 쌍선형 필터(bilinear filter)가 비활성화되고 표준 최근접 이웃
            % 필터(nearest neighbour filtering)로 대체됩니다. 이는 노이즈
            % Texture 안 픽셀들의 통계적 독립성을 유지하는 데 중요합니다!
            % 기본 쌍선형 필터링을 쓰면 배율을 적용할 때 국소 상관(local
            % correlation)이 생깁니다:
            Screen('DrawTexture', win, tex, [], dstRect(i,:), [], 0);

            % 그린 뒤에는 노이즈 Texture를 버려도 됩니다.
            Screen('Close', tex);
        end
        
        % 노이즈 패치를 백버퍼에 그리기 완료: 버퍼 스왑을 시작합니다.
        % 'asyncflag'가 0이면 버퍼 스왑이 수직 동기(vertical retrace)에
        % 맞춰집니다. 'asyncflag'가 2이면 버퍼 스왑이 즉시 일어납니다.
        % 벤치마크 용도로만 유용합니다!
        Screen('Flip', win, 0, dontclear, asyncflag);

        % 프레임 카운터를 증가시킵니다:
        count = count + 1;
    end

    % 끝났습니다. 평균 프레임 레이트를 출력합니다:
    telapsed = GetSecs - tstart
    updaterate = count / telapsed
    
    % 완료. Screen을 닫고 모든 리소스를 해제합니다:
    sca;
catch
    % 평소 쓰는 오류 처리기: 화면을 닫은 다음...
    sca;
    % ... 오류를 다시 던집니다.
    psychrethrow(psychlasterror);
end
