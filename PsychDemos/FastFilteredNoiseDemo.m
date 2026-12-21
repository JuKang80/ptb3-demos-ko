function FastFilteredNoiseDemo(validate, filtertype, rectSize, kwidth, scale, syncToVBL, dontclear)
% FastFilteredNoiseDemo([validate=1][, filtertype=1][, rectSize=128][, kwidth=5][, scale=1][, syncToVBL=1][, dontclear=0])
%
% GLSL fragment shader를 사용해 노이즈 패치(noise patch)를 실시간으로 빠르게
% 생성하고 필터링하고 그리는 방법을 보여 줍니다.
% 부하를 바꿔 가며 시스템 벤치마크에 활용해 보십시오. 이 데모가 마음에 든다면
% Alpha 블렌딩을 사용해 마스킹된 자극(masked stimulus)을 효율적으로 그리는
% 방법을 보여 주는 FastMaskedNoiseDemo도 살펴보십시오.
%
% filtertype = 적용할 필터의 종류입니다. 지원되는 필터는 아래 switch 문을
% 참고하십시오. 0은 필터링 없음, 1은 Gaussian blur입니다.
%
% rectSize = 생성할 무작위 노이즈 이미지의 크기로, rectSize x rectSize
%            픽셀입니다. Psychtoolbox 노이즈 Texture의 크기이기도 합니다.
%
% kwidth = 커널 크기를 변경할 수 있는 필터에서 사용할 커널 크기입니다.
% kwidth x kwidth 크기의 합성곱(convolution) 커널을 만듭니다.
%
% scale = 그릴 때 Texture에 적용할 확대/축소 배율입니다. 예를 들어
% scale = 2로 설정하면 입력 노이즈 이미지의 가로·세로 두 배 크기의 이미지를
% 그리기 위해 각 노이즈 픽셀이 복제됩니다. 이 데모에서는 최근접 이웃
% 필터(nearest neighbour filter)가 적용됩니다. 즉 픽셀은 쌍선형 필터링되지 않고
% 그대로 복제되는데, 무작위 픽셀 값들의 통계적 독립성을 유지하려면 이 점이
% 중요합니다!
%
% syncToVBL = 1이면 버퍼 스왑을 수직 귀선(vertical retrace)에 동기화합니다. 0이면
% 그리기가 끝나는 즉시 스왑합니다. 0 값은 시스템 전체의 벤치마크에 유용합니다.
% 측정된 프레임레이트가 모니터 refresh rate에 제한되지 않으므로, 루프에 아직
% 얼마만큼의 여유(headroom)가 있는지 느낄 수 있습니다.
%
% dontclear = 1로 설정하면 Flip 후 백버퍼가 자동으로 배경색으로 지워지지
% 않습니다. 오래된 그래픽 하드웨어에서는 최대 1밀리초를 아낄 수 있습니다.
%
% Intel Pentium-4 3.2 Ghz 머신에 NVidia GeForce 7800 GTX 그래픽 카드를 꽂고
% M$-Windows XP SP3에서 실행했을 때의 예시 결과:
%
% 256 x 256 노이즈 픽셀 패치 두 개를 1에서 5 사이의 임의 배율로 확대하면
% 초당 100 Hz의 다시 그리기 속도를 얻습니다.
%
% 256 x 256 노이즈 픽셀 패치 하나를 1에서 5 사이의 임의 배율로 확대하면
% 초당 196 Hz의 다시 그리기 속도를 얻습니다.
%
% 128 x 128 노이즈 픽셀 패치 두 개를 1에서 5 사이의 임의 배율로 확대하면
% 초당 360 - 380 Hz의 다시 그리기 속도를 얻습니다.
% 
% 128 x 128 노이즈 픽셀 패치 하나를 1에서 5 사이의 임의 배율로 확대하면
% 초당 670 Hz의 다시 그리기 속도를 얻습니다.

% Psychtoolbox-3에서 실행되지 않으면 스크립트를 중단합니다:
AssertOpenGL;

if IsOctave
    pkg load image;
end

% 지정하지 않은 모든 입력 인자에 기본값을 할당합니다:
numRects = 1;

if nargin < 1 || isempty(validate)
    validate = 1; % 기본적으로 필터 결과를 검증합니다:
end

if nargin < 2 || isempty(filtertype)
    filtertype = 1; % 기본값은 Gaussian blur입니다.
end

if nargin < 3 || isempty(rectSize)
    rectSize = 128; % 기본 패치 크기는 128 x 128 노이즈 픽셀입니다.
end

if nargin < 4 || isempty(kwidth)
    kwidth = 5; % 기본 커널 너비는 5 x 5입니다.
end

if nargin < 5 || isempty(scale)
    scale = 1; % 기본값은 패치를 확대/축소하지 않습니다.
end

if nargin < 6 || isempty(syncToVBL)
    syncToVBL = 1; % 기본값은 수직 귀선(vertical retrace)에 동기화입니다.
end

if syncToVBL > 0
    asyncflag = 0;
else
    asyncflag = 2;
end

if nargin < 7 || isempty(dontclear)
    dontclear = 0; % 기본값은 매 버퍼 스왑 후 백버퍼를 배경색으로 지우는 것입니다.
end

if dontclear > 0
    % 값을 2로 하면 버퍼 스왑 후 백버퍼를 전혀 변경하지 않습니다. 이 경우 그
    % 관리는 사용자의 책임이며, 최대 1밀리초를 아낄 수 있습니다.
    dontclear = 2;
end

try
    % 인덱스가 가장 큰 화면을 찾습니다:
    screenid = max(Screen('Screens'));

    % OpenGL을 초기화합니다. 이미지 처리에 필요합니다:
    InitializeMatlabOpenGL([], [], 1);
    
    % 해당 화면에 전체 화면 온스크린 창을 엽니다. 배경색은 회색이고
    % 더블 버퍼링이 켜집니다. 창 핸들 'win'과 창의 크기를 정의하는
    % 사각형 'winRect'를 반환합니다:
    PsychImaging('PrepareConfiguration');
    PsychImaging('AddTask', 'General', 'UseVirtualFramebuffer');
    [win, winRect] = PsychImaging('OpenWindow', screenid, 128);

    % 필터 커널을 만듭니다:
    stddev = kwidth / 2;

    switch(filtertype)
        case 0
            kernel = [1];
        case 1
            kernel = fspecial('gaussian', kwidth, stddev);
        case 2
            kernel = fspecial('prewitt');
        case 3
            kernel = fspecial('sobel');
        case 4
            kernel = fspecial('laplacian');
        case 5
            kernel = fspecial('gaussian', kwidth, stddev);
            kernel1 = fspecial('gaussian', [kwidth, 1], stddev);
            kernel2 = fspecial('gaussian', [1, kwidth], stddev);
        case 6
            kernel = randn(kwidth, kwidth);
        case 7
            kernel = ones(kwidth, kwidth)*1;
            for i=1:length(kernel)*length(kernel)
                kernel(i) = 1 - 2*mod(i,2);
            end
    end

    stype = 2;
    channels = 1;

    if filtertype > 0
        % 커널로 shader를 만듭니다:
        convoperator = CreateGLOperator(win, kPsychNeed32BPCFloat);
        if filtertype~=5
            Add2DConvolutionToGLOperator(convoperator, kernel, [], channels, 1, 4, stype);
        else
            Add2DSeparableConvolutionToGLOperator(convoperator, kernel1, kernel2, [], channels, 1, 4, stype);
        end
    end

    glFinish;

    % 무작위 노이즈 패치를 그릴 목적지 사각형 위치를 계산합니다:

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
        % 같은 위치를 중심으로 하되 픽셀 노이즈 행렬 'objRect' 크기의 'scale'배인
        % 새 사각형을 만듭니다:
        dstRect(i,:)=CenterRectOnPoint(objRect * scale, xc, yc);
    end

    % 프레임 카운터를 0으로 초기화하고 시작 타임스탬프를 기록합니다:
    count = 0; 
    glFinish;
    tstart = GetSecs;
    endtime = tstart + 5;
    xtex = 0;

    % 노이즈 이미지 그리기 루프를 20초 동안 실행합니다.
    while GetSecs < endtime
        % 프레임 카운터를 증가시킵니다:
        count = count + 1;

        % 'numRects'개의 노이즈 이미지를 생성해 그립니다:
        for i=1:numRects
            % Matlab으로 noiseimg 노이즈 이미지 행렬을 계산합니다:
            % 평균 128, 표준편차 50인 정규분포 노이즈이며 각 픽셀은
            % 독립적으로 계산됩니다:
            noiseimg=(50*randn(rectSize, rectSize) + 128);
            %noiseimg=ones(rectSize, rectSize)*255;
            %noiseimg=imread([PsychtoolboxRoot '/PsychDemos/konijntjes1024x768gray.jpg']);
            if validate
                noiseimg=uint8(noiseimg);
                noiseimg=double(noiseimg);
            end

            % 노이즈 이미지를 텍스처 'tex'로 변환합니다:
            tex=Screen('MakeTexture', win, noiseimg,[],[],0);

            % 목적지 사각형 'dstRect(i,:)'이 정의하는 화면 위치에 텍스처를
            % 그립니다. dstRect가 노이즈 이미지 'noiseimg'보다 크면 PTB가
            % 노이즈 이미지를 자동으로 확대합니다. 노이즈 이미지를 그릴 때
            % 'filterMode' 플래그를 0으로 설정합니다. 그러면 쌍선형 필터가
            % 비활성화되고 표준 최근접 이웃 필터링으로 대체됩니다. 이는 노이즈
            % 텍스처에서 픽셀들의 통계적 독립성을 유지하는 데 중요합니다!
            % 기본 쌍선형 필터링은 국소적인 상관관계를 만들어 냅니다:
            if validate
                glFinish;
                tic
                % 텍스처에 필터를 적용합니다:
                xtex = Screen('TransformTexture', tex, convoperator, [], xtex);
                Screen('DrawTexture', win, xtex, [], dstRect(i,:), [], 0);
                %Screen('DrawTexture', win, tex, [], dstRect(i,:), [], 0, [], [], shader);
                glFinish;
                gput(count) = toc;
            else                
                % 텍스처에 필터를 적용합니다:
                xtex = Screen('TransformTexture', tex, convoperator, [], xtex);
                Screen('DrawTexture', win, xtex, [], dstRect(i,:), [], 0);
            end

            if validate
                % CPU에서 같은 합성곱을 계산합니다:
                %noiseimg = single(noiseimg);
                tic
                if filtertype ~=5
                    ref = conv2(noiseimg, single(kernel), 'same');
                else
                    ref = conv2(single(kernel1), single(kernel2), noiseimg, 'same');
                end
                cput(count) = toc;
                %ref = uint8(0.5 + ref);
                %ref = single(ref);
            end

            % 그린 뒤 노이즈 텍스처는 버려도 됩니다.
            Screen('Close', tex);
        end

        % 백버퍼에 노이즈 패치 그리기를 마쳤습니다. 버퍼 스왑을 시작합니다.
        % 'asyncflag'가 0이면 버퍼 스왑이 수직 귀선(vertical retrace)에 동기화됩니다.
        % 'asyncflag'가 2이면 버퍼 스왑이 즉시 일어납니다. 벤치마크에만
        % 유용합니다!
        Screen('Flip', win, 0, dontclear, asyncflag);

        if validate
            %gpu = (Screen('GetImage', win, dstRect(1,:)));
            gpu = Screen('GetImage', xtex, [], [], 1, 1) * 255;
            blah = class(gpu)
            bluh = class(ref)
            m0=size(gpu)
            m1=max(max(gpu))
            m2=min(min(gpu))
            m3=max(max(ref))
            m4=min(min(ref))

            difference = gpu(:,:,1) - ref;
            difference = abs(difference(length(kernel):end-length(kernel), length(kernel):end-length(kernel)));
            maxdiff = max(max(difference))
        end        
    end

    % 작업이 끝났습니다. 평균 프레임레이트를 출력합니다:
    glFinish;
    telapsed = GetSecs - tstart
    updaterate = count / telapsed

    % 완료. Screen을 닫고 모든 리소스를 해제합니다:
    sca;

    if validate
        avgspeedup=mean(cput(2:end)) / mean(gput(2:end))
        close all;
        imagesc(difference);
        figure;
        imagesc(ref);
        figure;
        imagesc(gpu);
    end
catch
    % 일반적인 오류 처리기: 화면을 닫은 다음...
    sca;
    % ... 오류를 다시 던집니다.
    psychrethrow(psychlasterror);
end
