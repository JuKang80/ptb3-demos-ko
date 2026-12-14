function GazeContingentTutorial(mode, ms, myimgfile)
%
% ___________________________________________________________________
%
% 일반적인 시선-종속(gaze-contingent) 디스플레이의 데모 구현입니다.
% 입력 이미지 하나를 이미지 처리로 두 개의 이미지로 나눕니다. 하나는
% 피험자가 응시하는 화면 위치(아이트래커 기준)에 표시할 이미지이고,
% 다른 하나는 피험자 시야의 주변부(periphery)에 표시할 이미지입니다.
% 두 이미지는 가우시안 가중치 마스크(조리개, aperture)를 통해 서로
% 블렌딩됩니다. 마스크는 응시 중심에 맞춰져 있어 두 이미지 사이를
% 부드럽게 전환해 줍니다.
%
% 이 예제는 공간적 가우시안 가중치 마스크를 기반으로 두 이미지를 합성하는
% OpenGL Alpha 블렌딩의 활용을 보여 줍니다. 합성은 그래픽 하드웨어가
% 수행합니다.
%
% 함께 보기: PsychDemos, MovieDemo, DriftDemo

% HISTORY
%
% mm/dd/yy 
% 
%  7/23/05    mk      Derived it from Frans Cornelissens AlphaImageDemoOSX.
% 11/19/06    dhb     Remove OSX from name.
% 11/11/14    mk      Clean up, modernize, use 0-1 color range.

% 0.0~1.0으로 정규화된 새 방식의 색상 지정을 사용합니다:
PsychDefaultSetup(2);

% 색상/회색조 모드의 기본값을 설정합니다.
if nargin < 1
    mode = 1;
end

% 기본 조리개 크기를 2*200 x 2*200 픽셀로 설정합니다.
if nargin < 2
    ms=200;
end

basepath = [ PsychtoolboxRoot 'PsychDemos' filesep ];

% 별도로 지정한 이미지가 없으면 기본 데모 이미지를 사용합니다.
if nargin < 3
    myimgfile= [basepath 'konijntjes1024x768.jpg'];
end

myblurimgfile= [basepath 'konijntjes1024x768blur.jpg'];
mygrayimgfile= [basepath 'konijntjes1024x768gray.jpg'];

try
    fprintf('GazeContingentDemo (%s)\n', datestr(now));
    fprintf('Press a key or click on mouse to stop demo.\n');

    % 배경색을 검은색(강도 0)으로 설정합니다:
    backgroundcolor = 0.0;


    % 화면 목록을 가져와 화면 번호가 가장 큰 화면을 선택합니다.
    screenNumber=max(Screen('Screens'));

    % 더블 버퍼링되는 전체 화면 창을 엽니다. PsychImaging()을 사용하므로 예전
    % 0~255 범위 대신 0.0~1.0으로 정규화된 색상 형식으로 그립니다:
    [w, wRect] = PsychImaging('OpenWindow', screenNumber, backgroundcolor);

    % 이미지 파일을 불러옵니다:
    fprintf('Using image ''%s''\n', myimgfile);
    imdata=imread(myimgfile);
    imdatablur=imread(myblurimgfile);
    imdatagray=imread(mygrayimgfile);

    % 이미지가 화면 크기보다 크면 잘라 냅니다. MakeTexture에서는 이미지
    % 크기 조정을 지원하지 않습니다:
    [iy, ix, id]=size(imdata);
    [wW, wH]=WindowSize(w);

    if ix>wW || iy>wH
        disp('Image size exceeds screen size');
        disp('Image will be cropped');
    end

    if ix>wW
        cl=round((ix-wW)/2);
        cr=(ix-wW)-cl;
    else
        cl=0;
        cr=0;
    end
    if iy>wH
        ct=round((iy-wH)/2);
        cb=(iy-wH)-ct;
    else
        ct=0;
        cb=0;
    end

    % imdataXXX 변수들은 잘라 낸 이미지입니다.
    imdata=imdata(1+ct:iy-cb, 1+cl:ix-cr,:);
    imdatablur=imdatablur(1+ct:iy-cb, 1+cl:ix-cr,:);
    imdatagray=imdatagray(1+ct:iy-cb, 1+cl:ix-cr,:);

    % 중심와 영역(fovea)과 주변부에 표시할 이미지를 계산합니다:
    switch (mode)
        case 1
            % 모드 1:
            % 중심와에는 원본 이미지 데이터를 사용합니다:
            foveaimdata = imdata;
            % 주변부에는 회색조 버전을 사용합니다:
            peripheryimdata = imdatagray;
        case 2
            % 중심와에는 원본 이미지 데이터를 사용합니다:
            foveaimdata = imdata;
            % 주변부에는 흐린(blur) 버전을 사용합니다:
            peripheryimdata = imdatablur;
        case 3
            % 중심와에는 색상 반전된 이미지 데이터를 사용합니다:
            foveaimdata(:,:,:) = 255 - imdata(:,:,:);
            % 주변부에는 원본 데이터를 사용합니다:
            peripheryimdata = imdata;             
        case 4
            % 테스트용 설정: 화면에 중심와 영역이 전혀 보이지 않아야 하며,
            % 이는 블렌딩이 제대로 동작하는지 확인하는 기본 정확성 테스트입니다.
            foveaimdata = imdata;
            peripheryimdata = imdata;             
        otherwise
            % 알 수 없는 모드입니다! 강제로 중단합니다:
            fprintf('Invalid mode provided!');
            abortthisbeast
    end

    % 중심와 영역용 Texture를 만듭니다:
    foveatex=Screen('MakeTexture', w, foveaimdata);
    tRect=Screen('Rect', foveatex);

    % 주변부(비-중심와) 영역용 Texture를 만듭니다:
    nonfoveatex=Screen('MakeTexture', w, peripheryimdata);
    [ctRect, dx, dy]=CenterRect(tRect, wRect);

    % 투명도(또는 혼합 가중치) 마스크로 사용할 Luminance + Alpha 2층 행렬을
    % 만듭니다. 1층(Luminance)은 휘도 값 1.0(흰색)으로 채웁니다. ones() 함수를
    % 쓰면 두 층이 먼저 1.0으로 채워지기 때문에 이 작업이 간단합니다:
    [x,y] = meshgrid(-ms:ms, -ms:ms);
    maskblob = ones(2*ms+1, 2*ms+1, 2);

    % 이제 2층(투명도, 즉 Alpha)을 가우시안 투명도/혼합 마스크로
    % 덮어씁니다.
    xsd = ms / 2.2;
    ysd = ms / 2.2;
    maskblob(:,:,2) = 1 - exp(-((x / xsd).^2) - ((y / ysd).^2));

    % 투명도 마스크 Texture 하나를 만듭니다:
    masktex = Screen('MakeTexture', w, maskblob);
    mRect = Screen('Rect', masktex);

    fprintf('Size image texture: %d x %d\n', RectWidth(tRect), RectHeight(tRect));
    fprintf('Size  mask texture: %d x %d\n', RectWidth(mRect), RectHeight(mRect));

    % 빈 화면을 보여 주기 위해 먼저 Flip합니다:
    Screen('Flip', w);

    % 마우스 커서 위치가 아이트래커에서 들어오는 (x,y) 입력을 시뮬레이션하는
    % 응시 위치(고정점 중심) 역할을 합니다. 커서를 처음에는 화면 중앙에 두되
    % 화면에는 보이지 않게 숨깁니다:
    [a,b] = RectCenter(wRect);
    SetMouse(a,b,screenNumber);
    HideCursor;
    buttons = 0;

    priorityLevel=MaxPriority(w);
    Priority(priorityLevel);

    % 키보드의 모든 키가 떼어질 때까지 기다립니다:
    KbReleaseWait;

    mxold=0;
    myold=0;

    % 주변부 이미지를 보여 줍니다:
    Screen('DrawTexture', w, nonfoveatex);
    Screen('TextSize', w, 24);
    DrawFormattedText(w, 'Step1: Create Non-foveated (periphery) texture:\nPress mouse button to continue\n', 0, 40, 1, 50);
    Screen('Flip', w);

    % 마우스 클릭을 기다립니다:
    GetClicks;

    % 중심와 이미지를 보여 줍니다:
    Screen('DrawTexture', w, foveatex);
    Screen('TextSize', w, 24);
    DrawFormattedText(w, 'Step2: Create Fovea texture:\nPress mouse button to continue\n', 0, 40, 1, 50);
    Screen('Flip', w);
    GetClicks;

    mode = 0;

    % 무한 표시 루프: "응시 위치"가 바뀔 때마다 화면을 갱신합니다.
    % 루프는 키보드를 누르거나 마우스를 클릭하면 종료됩니다:
    while 1
        % 현재 마우스 커서 위치(우리의 "의사 아이트래커")를 읽어
        % (mx,my)를 응시 위치로 사용합니다.
        [mx, my, buttons]=GetMouse;

        if any(buttons)
            while any(buttons)
                [mx, my, buttons]=GetMouse; %(w);
            end

            mode = mode + 1;
            mxold = -1;

            if mode == 4
                break;
            end
        end

        % 응시 위치가 바뀐 경우에만 다시 그립니다:
        if (mx~=mxold || my~=myold)
            % 소스 Rect와 대상 Rect의 위치·크기를 계산하고 화면 영역에 맞게 자릅니다:
            myrect=[mx-ms my-ms mx+ms+1 my+ms+1];
            dRect = ClipRect(myrect,ctRect);
            sRect=OffsetRect(dRect, -dx, -dy);

            % 유효한 대상 사각형인가요?
            if ~IsEmptyRect(dRect)
                % 그렇다면 현재 프레임의 이미지를 그립니다:

                % 1단계: Alpha 마스크를 backbuffer에 그립니다. 이 마스크가 중심와
                % 처리를 위한 조리개를 정의합니다. 응시 중심의 Alpha 값은 0이고,
                % Alpha 값은 응시 중심에서 멀어질수록 가우시안 함수에 따라 커지며
                % 조리개 경계에서 1.0에 가까워집니다...
                if mode > 0
                    % masktex를 실제로 사용해 전환/혼합을 정의합니다:

                    % 먼저 framebuffer를 backgroundcolor로 지웁니다. 이때 Alpha 블렌딩은
                    % 사용하지 않고(== GL_ONE, GL_ZERO), 모든 채널 [1 1 1 1]에 쓰기를
                    % 허용해 모든 픽셀이 올바른 시작 값으로 지워지도록 합니다:
                    Screen('BlendFunction', w, GL_ONE, GL_ZERO, [1 1 1 1]);
                    Screen('FillRect', w, backgroundcolor);

                    % 그다음 Alpha 블렌딩을 끈 상태에서 마스크 Texture를 그리되,
                    % Alpha 채널에만 그립니다. RGB 색상 채널은 건드리지 않도록 채널
                    % 마스크 [R G B A] = [0 0 0 1]을 사용해 Alpha 채널에만 그리기를
                    % 허용합니다:
                    Screen('BlendFunction', w, GL_ONE, GL_ZERO, [0 0 0 1]);
                    Screen('DrawTexture', w, masktex, [], myrect);
                else
                    % framebuffer의 Alpha/마스크 채널과 새 masktex 자체를 시각화해
                    % 개념을 설명합니다. Alpha 값 1은 흰색, 0은 검은색, 중간값은
                    % 회색조로 표시됩니다:
                    Screen('BlendFunction', w, GL_SRC_ALPHA, GL_ZERO);
                    Screen('FillRect', w, 1);
                    Screen('DrawTexture', w, masktex, [], myrect);
                end

                % 2단계: 주변부 이미지를 그립니다. backbuffer의 Alpha 값이 1.0이거나
                % 그에 가까운 곳에만(그리고 점점 더) 그려지므로, Alpha 값이 낮거나 0인
                % 중심와 영역은 그대로 남습니다. 각 픽셀의 색상 값을 backbuffer의
                % 해당 Alpha 값(GL_DST_ALPHA)으로 가중해 처리합니다. [1 1 1 0]으로
                % Alpha 채널 쓰기를 막아 Alpha 마스크는 그대로 두고 RGB 색상 채널만
                % 영향을 받게 합니다:
                if mode == 1 || mode == 3
                    Screen('BlendFunction', w, GL_DST_ALPHA, GL_ZERO, [1 1 1 0]);
                    Screen('DrawTexture', w, nonfoveatex, [], ctRect);
                end

                % 3단계: 중심와 이미지를 그리되, backbuffer의 Alpha 값이 0이거나 낮은
                % 곳에만(그리고 점점 더) 그립니다. 각 색상 값을 backbuffer의 해당
                % Alpha 값에 대해 1에서 뺀 값(GL_ONE_MINUS_DST_ALPHA)으로 가중해
                % 처리합니다.
                if mode == 2 || mode == 3
                    Screen('BlendFunction', w, GL_ONE_MINUS_DST_ALPHA, GL_ONE, [1 1 1 0]);
                    Screen('DrawTexture', w, foveatex, sRect, dRect);
                end

                % 각 단계를 설명하는 글자를 그립니다:
                switch(mode)
                    case 0,
                        txt = 'Draw gaussian aperture mask texture around center of fixation (aka mouse position):\nThis shows the alpha mask channel of the framebuffer used for mixing of the images (white = 1.0 alpha weight, black = 0.0 alpha weight)';
                    case 1,
                        txt = 'Draw periphery texture, but weight each incoming source color pixel by the alpha value stored in the framebuffers alpha channel';
                    case 2,
                        txt = 'Draw fovea texture, but weight each incoming source color pixel by 1 minus the alpha value stored in the framebuffers alpha channel';
                    case 3,
                        txt = 'Perform alpha weighted compositing (all previous steps together):\n1. Draw alpha weight mask according to mouse position,\n2. Overdraw with alpha-weighted periphery texture,\n3. Overdraw with 1-alpha weighted fovea texture.';
                end
                txt = [txt '\nMouse click for next step.'];
                DrawFormattedText(w, txt, 0, 40, [1 0 0], 60);

                % 최종 결과를 화면에 표시합니다. 'Flip'은 그리기 표면도 검은색 배경과
                % Alpha 값 0으로 다시 지웁니다:
                Screen('Flip', w);
            end
        end

        % 마지막 응시 위치를 기록합니다:
        mxold=mx;
        myold=my;

        % 실시간 우선순위에서 시스템에 과부하가 걸리지 않도록
        % 루프를 반복할 때마다 1ms씩 기다립니다:
        WaitSecs('YieldSecs', 0.001);

        % 키 입력 또는 마우스 클릭 시 데모를 종료합니다:
        if KbCheck || any(buttons)
            break;
        end
    end

    % 마지막으로 전체 이미지를 한 번 더 표시합니다...
    Screen('BlendFunction', w, GL_ONE, GL_ZERO);
    Screen('DrawTexture', w, foveatex);
    Screen('Flip', w);

    % 온스크린 창과 오프스크린 창을 닫을 때와 같은 명령으로
    % Texture도 함께 닫힙니다.
    sca;
    ShowCursor;
    Priority(0);
    fprintf('End of GazeContingentDemo. Bye!\n\n');
    return;
catch
    % 이 "catch" 구역은 위 "try" 구역에서 오류가 났을 때 실행됩니다.
    % 중요한 점은 화면 창이 열려 있으면 반드시 닫아 준다는 것입니다.
    sca;
    ShowCursor;
    Priority(0);
    psychrethrow(psychlasterror);
end %try..catch..
