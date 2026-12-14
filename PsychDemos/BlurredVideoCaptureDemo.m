function BlurredVideoCaptureDemo(filtertype, kwidth, deviceIndex)
% BlurredVideoCaptureDemo - 비디오 캡처 영상에 이미지 필터를 적용하는 방법을 보여줍니다.
%
% 이 데모에서는 기본 카메라로 캡처한 라이브 비디오 스트림에 2D 컨볼루션
% 커널을 적용하는 방법을 다룹니다. 컨볼루션은 Matlab/Octave가 CPU에서
% 수행하지 않고 GPU에서 하드웨어 가속으로 실행되므로 훨씬 빠릅니다.
%
% 사용법:
%
% BlurredVideoCaptureDemo([filtertype=1][, kwidth=11][, deviceIndex=0])
%
% 'filtertype'은 선택 사항이며 다음 값을 사용할 수 있습니다:
%
% 0 = 없음.
% 1 = 가우시안 블러 - 기본값입니다.
% 2 = Prewitt 연산자.
% 3 = Unsharp 연산자.
% 4 = Sobel 연산자.
% 5 = Log 연산자.
%
% 필터는 fspecial() 함수로 선택한 뒤 적절한 컨볼루션 커널로 변환합니다.
% fspecial()을 사용하려면 Matlab Image Processing Toolbox나 이에 해당하는
% Octave 패키지가 설치되어 있어야 할 수 있습니다.
%
% 'kwidth' = 선택 사항인 컨볼루션 커널의 폭(픽셀 단위)입니다. 기본값은 11입니다.
%
% 'deviceIndex' = 선택 사항인 비디오 캡처 장치 인덱스입니다. 기본값은
% 자동으로 선택되는 기본 비디오 소스입니다.
%
% 아무 키나 누르면 데모가 끝납니다.
%

AssertOpenGL;
screen=max(Screen('Screens'));

if IsOctave
  pkg load image;
end

if nargin < 1 || isempty(filtertype)
    filtertype = 1;
end

if nargin < 2 || isempty(kwidth)
    kwidth=11;
end

if nargin < 3 || isempty(deviceIndex)
    deviceIndex = [];
end

try
    InitializeMatlabOpenGL;
    
    win=Screen('OpenWindow', screen, 0);
    
    % 처음에는 빈 화면으로 Flip합니다:
    Screen('Flip',win);
    
    % 안내 문구의 글자 크기를 설정합니다. Linux에서는 24픽셀도 괜찮습니다.
    Screen('TextSize', win, 24);
    
    % 필터 커널을 만듭니다:
    stddev = kwidth / 3;
    
    switch(filtertype)
        case 0
            kernel = [];
        case 1
            kernel = fspecial('gaussian', kwidth, stddev);
        case 2
            kernel = fspecial('prewitt');
        case 3
            kernel = fspecial('unsharp');
        case 4
            kernel = fspecial('sobel');
        case 5
            kernel = fspecial('log');
    end
    
    if filtertype > 0
        % 커널로 셰이더를 만듭니다:
        shader = EXPCreateStatic2DConvolutionShader(kernel, 3, 3, 0, 1);
    else
        % 필터링을 요청하지 않았으므로 고정 기능 파이프라인을 선택합니다
        shader = 0;
    end
    
    % 비디오 캡처 장치를 엽니다:
    grabber = Screen('OpenVideoCapture', win, deviceIndex);
    
    % 비디오 캡처를 시작합니다:
    Screen('StartVideoCapture', grabber);
    
    count = 0;
    t=GetSecs;
    
    % 키를 누르거나 10분이 지날 때까지 반복합니다:
    while ((GetSecs - t) < 600) && ~KbCheck
        
        % 다음 비디오 영상을 기다립니다:
        tex = Screen('GetCapturedImage', win, grabber, 1);
        
        % 유효한가요?
        if tex > 0
            % 프레임그래버에서 가져온 새 비디오 텍스처를 그립니다.
            Screen('DrawTexture', win, tex, [], [], [], [], [], [], shader);
            Screen('Close', tex);
            
            % 화면에 표시합니다:
            Screen('Flip', win);
        end
        
        count = count + 1;
    end
    
    telapsed = GetSecs - t
    
    % 비디오 소스를 중지하고 닫습니다:
    Screen('StopVideoCapture', grabber);
    Screen('CloseVideoCapture', grabber);
    
    % 나머지도 모두 정리합니다:
    sca;
    
    avgfps = count / telapsed
catch
    sca;
    psychrethrow(psychlasterror);
end
