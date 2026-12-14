function ImageWarpingDemo

% PTB-3가 제대로 설치되어 동작하는지 확인합니다.
AssertOpenGL;

% 온스크린 창에 사용할 디스플레이 중 id가 가장 큰 화면을 선택합니다:
screenid = max(Screen('Screens'));

try
    % 검은색 배경(clear color)으로 온스크린 창을 엽니다:
    [win, winRect] = Screen('OpenWindow', screenid, 0);
    [xp, yp] = RectCenter(winRect);
    SetMouse(xp, yp, win);
    
    % 파일 시스템에서 사랑스러운 토끼 이미지를 읽어 들입니다:
    bunnyimg = imread([PsychtoolboxRoot 'PsychDemos/konijntjes1024x768.jpg']);
    bunnytex = Screen('MakeTexture', win, bunnyimg);
    
    bunnyRect = CenterRect(Screen('Rect', bunnytex), winRect);
    xoffset = bunnyRect(RectLeft);
    yoffset = bunnyRect(RectTop);
    
    % 이미지 왜곡(warp)을 적용할 warpoperator를 생성합니다:
    warpoperator = CreateGLOperator(win);
    warpmap = AddImageWarpToGLOperator(warpoperator, winRect);
    
    w = floor(size(bunnyimg,2)/5);
    h = floor(size(bunnyimg,1)/5);
    [x,y]=meshgrid(-w/2:w/2,-h/2:h/2);
    warpimage = zeros(h+1, w+1, 3);
    
    warpedtex = 0;
    count = 0;
    
    while ~KbCheck
        % 프레임 카운터를 갱신합니다. 이 값은 "시뮬레이션 시간"으로도 사용됩니다:
        count = count + 1;

        % 마우스 위치를 조회해 "warp map"을 어디에 놓을지 결정합니다:
        [xp, yp] = GetMouse(win);
        xp = xp - xoffset;
        yp = yp + yoffset;

        % 왜곡 벡터(distortion vector)를 담은 텍스처를 계산합니다:
        % Red 채널은 x 오프셋 성분을, Green 채널은 y 오프셋 성분을 인코딩합니다:

        % 여기서는 사인파 형태의 변조(sinusoidal modulation)를 적용합니다:
        warpimage(:,:,1) = (sin(sqrt((x/10).^2 + (y/10).^2) + count/10) + 1) * 6;
        warpimage(:,:,2) = (cos(sqrt((x/10).^2 + (y/10).^2) + count/10) + 1) * 6;

        % 1.0보다 크거나 음수인 소수(fractional) 오프셋도 정의할 수 있도록
        % 부동소수점(floating point) 텍스처를 만드는 것이 중요합니다:
        modtex = Screen('MakeTexture', win, warpimage, [], [], 1);

        % warpmap을 갱신합니다. 먼저 오프셋 0으로 지운 다음,
        % 마우스 위치에 우리 텍스처를 그려 넣습니다:
        Screen('FillRect', warpmap, 0);
        Screen('DrawTexture', warpmap, modtex, [], CenterRectOnPoint(Screen('Rect', modtex), xp, yp));
        
        % 텍스처를 삭제합니다. 다음 반복에서 다시 생성됩니다:
        Screen('Close', modtex);
        
        % 토끼 이미지에 image warpmap을 적용합니다:
        warpedtex = Screen('TransformTexture', bunnytex, warpoperator, warpmap, warpedtex);

        % 왜곡된 토끼를 그리고 화면에 표시합니다:
        Screen('DrawTexture', win, warpedtex);
        Screen('Flip', win);
    end
        
    % 끝났습니다. 디스플레이를 닫고 반환합니다:
    sca;
    return;
    
catch
    sca;
    psychrethrow(psychlasterror);
end
