function GazeContingentDemo(mode, ms, myimgfile, usehmd)
%
% ___________________________________________________________________
%
% 일반적인 시선 조건부(gaze-contingent) 디스플레이의 데모 구현입니다.
% 입력 이미지 하나를 받아 이미지 처리로 두 개의 이미지를 만듭니다: 피험자가
% 응시하는 화면 위치(아이트래커 기준)에 표시할 이미지와, 피험자 시야의
% 주변부(periphery)에 표시할 두 번째 이미지입니다. 이 두 이미지는
% 가우시안 가중 마스크(gaussian weight mask, 일종의 aperture)로 서로
% 블렌딩됩니다. 마스크는 응시 중심에 맞춰져 있으며 두 이미지 사이를
% 부드럽게 전환해 줍니다.
%
% 이 데모는 공간적 가우시안 가중 마스크를 기준으로 두 이미지를 합성하는
% OpenGL Alpha 블렌딩의 활용 예를 보여 줍니다. 합성은 그래픽 하드웨어가
% 수행합니다.
%
% 선택적 'usehmd' 매개변수를 1로 설정하면 데모가 VR HMD에 표시되며, 그
% HMD에 지원되는 아이트래커가 있으면 이를 사용해 사용자의 추적된 시선에
% 따라 중심 시야 영역(foveated area)을 시선 조건부로 움직입니다.
%
% See also: PsychDemos, MovieDemo, DriftDemo

% HISTORY
%
% mm/dd/yy
%
%  7/23/05    mk      Derived it from Frans Cornelissens AlphaImageDemoOSX.
% 11/19/06    dhb     Remove OSX from name.

% 벤치마킹을 하려면 hurryup = 1로 설정하세요. 이 경우 retrace 동기화가
% 꺼지므로 최대 refresh rate를 얻을 수 있습니다.
hurryup=0;

% 기본 모드를 color vs. gray로 설정합니다.
if nargin < 1 || isempty(mode)
    mode = 1;
end

% 기본 aperture 크기를 2*200 x 2*200 픽셀로 설정합니다.
if nargin < 2 || isempty(ms)
    ms=200;
end

basepath = [ PsychtoolboxRoot 'PsychDemos' filesep ];

% 특별한 이미지를 지정하지 않았으면 기본 데모 이미지를 사용합니다.
if nargin < 3 || isempty(myimgfile)
    myimgfile= [basepath 'konijntjes1024x768.jpg'];
end

myblurimgfile= [basepath 'konijntjes1024x768blur.jpg'];
mygrayimgfile= [basepath 'konijntjes1024x768gray.jpg'];

if nargin < 4 || isempty(usehmd)
    usehmd = 0;
end

% 기본적으로는 시선 추적을 사용하지 않습니다:
gazetracking = 0;

try
    fprintf('GazeContingentDemo (%s)\n', datestr(now)); %#ok<TNOW1,DATST>
    fprintf('Press a key or click on mouse to stop demo.\n');

    PsychDefaultSetup(1);

    % 화면 목록을 가져와 가장 번호가 높은 화면을 선택합니다. 정의상 Screen 0은
    % 메뉴 막대가 있는 디스플레이입니다. 모니터 두 대가 연결된 경우 메뉴 막대가
    % 없는 쪽을 자극 표시 화면으로 쓰는 경우가 많습니다. 디스플레이 번호가
    % 가장 높은 화면을 고르는 것이 자극을 어디에 표시하고 싶은지에 대한 가장
    % 좋은 추측입니다.
    screenNumber=max(Screen('Screens'));
    backgroundcolor = GrayIndex(screenNumber);

    % 더블 버퍼링(double buffered) 전체 화면 창을 엽니다.
    PsychImaging('PrepareConfiguration');
    if usehmd
        hmd = PsychVRHMD('AutoSetupHMD', 'Monoscopic', 'NoTimingSupport NoTimestampingSupport DebugDisplay Eyetracking');
        if isempty(hmd)
            fprintf('User wants to use HMD, but no HMD detected. Game over!\n');
            return;
        end
    end

    [w, wRect] = PsychImaging('OpenWindow', screenNumber, backgroundcolor);

    % 아이트래킹이 가능한 HMD가 있으면 시선 추적 기반 렌더링을
    % 활성화합니다:
    if usehmd
        hmdinfo = PsychVRHMD('GetInfo', hmd);
        if hmdinfo.eyeTrackingSupported
            gazetracking = 1;
        end
    end

    % 이미지 파일을 로드합니다:
    fprintf('Using image ''%s''\n', myimgfile);
    imdata=imread(myimgfile);
    imdatablur=imread(myblurimgfile);
    imdatagray=imread(mygrayimgfile);

    % 이미지가 화면 크기보다 크면 잘라 냅니다. MakeTexture에서는 이미지
    % 스케일링을 지원하지 않습니다.
    [iy, ix,~]=size(imdata);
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

    % imdata는 잘라 낸 이미지 버전입니다.
    imdata=imdata(1+ct:iy-cb, 1+cl:ix-cr,:);
    imdatablur=imdatablur(1+ct:iy-cb, 1+cl:ix-cr,:);
    imdatagray=imdatagray(1+ct:iy-cb, 1+cl:ix-cr,:);

    % 중심 시야 영역(foveated region)과 주변부(periphery)용 이미지를
    % 계산합니다:
    switch (mode)
        case 1
            % 모드 1:
            % 중심 시야(fovea)에는 원본 이미지 데이터를 넣습니다:
            foveaimdata = imdata;
            % 주변부에는 그레이스케일 버전을 넣습니다:
            peripheryimdata = imdatagray;
        case 2
            % 중심 시야에는 원본 이미지 데이터를 넣습니다:
            foveaimdata = imdata;
            % 주변부에는 블러 처리된 버전을 넣습니다:
            peripheryimdata = imdatablur;
        case 3
            % 중심 시야에는 색 반전 이미지 데이터를 넣습니다:
            foveaimdata(:,:,:) = 255 - imdata(:,:,:);
            % 주변부에는 원본 데이터를 넣습니다:
            peripheryimdata = imdata;
        case 4
            % 테스트 케이스: 화면에 중심 시야 영역이 전혀 보이지 않아야
            % 합니다. 블렌딩의 기본 정확성 테스트입니다.
            foveaimdata = imdata;
            peripheryimdata = imdata;
        otherwise
            % 알 수 없는 모드입니다. 강제로 중단합니다:
            fprintf('Invalid mode provided!');
            abortthisbeast
    end

    % 중심 시야 영역용 텍스처를 만듭니다:
    foveatex=Screen('MakeTexture', w, foveaimdata);
    tRect=Screen('Rect', foveatex);

    % 주변부(비중심 시야) 영역용 텍스처를 만듭니다:
    nonfoveatex=Screen('MakeTexture', w, peripheryimdata);
    [ctRect, dx, dy]=CenterRect(tRect, wRect);

    % 투명도 마스크로 사용할 Luminance+Alpha 행렬을 만듭니다:
    % 레이어 1(Luminance)은 'backgroundcolor'로 채웁니다.
    transLayer=2;
    [x,y]=meshgrid(-ms:ms, -ms:ms);
    maskblob=ones(2*ms+1, 2*ms+1, transLayer) * backgroundcolor;

    % 레이어 2(Transparency aka Alpha)는 가우시안 투명도 마스크로
    % 채웁니다.
    xsd=ms/2.2;
    ysd=ms/2.2;
    maskblob(:,:,transLayer)=round(255 - exp(-((x/xsd).^2)-((y/ysd).^2))*255);

    % 투명도 마스크 텍스처 하나를 만듭니다:
    masktex=Screen('MakeTexture', w, maskblob);
    mRect=Screen('Rect', masktex);

    fprintf('Size image texture: %d x %d\n', RectWidth(tRect), RectHeight(tRect));
    fprintf('Size  mask texture: %d x %d\n', RectWidth(mRect), RectHeight(mRect));

    % 빈 화면을 보여 주기 위해 처음 한 번 Flip합니다:
    Screen('Flip', w);

    % 마우스 커서 위치가 아이트래커의 (x,y) 입력을 시뮬레이션하는
    % 응시 위치(고정점 중심)를 정의합니다. 커서를 처음에는 화면 중심에
    % 놓습니다:
    [a,b]=RectCenter(wRect);
    SetMouse(a,b,screenNumber); % 커서를 설정하고 적용될 때까지 기다립니다

    HideCursor;
    buttons=0;

    priorityLevel=MaxPriority(w);
    Priority(priorityLevel);

    % 키보드의 모든 키가 떼어질 때까지 기다립니다:
    KbReleaseWait;

    mxold = 0;
    myold = 0;
    mx = mxold;
    my = myold;

    tavg = 0;
    ncount = 0;

    oldvbl = Screen('Flip', w);

    % 무한 표시 루프: "시선 위치"가 바뀔 때마다 디스플레이를 갱신합니다.
    % 루프는 키 입력, 마우스 클릭, 또는 10000프레임 이후에 종료됩니다...
    while (ncount < 10000)
        % 현재 마우스 커서 위치(우리의 "가짜 아이트래커")를 조회합니다.
        % (mx,my)가 우리의 시선 위치입니다.
        if hurryup == 0
            if gazetracking
                state = PsychVRHMD('PrepareRender', hmd, [], 4);
                if state.gazeStatus(1) >= 3
                    mx = state.gazePos{1}(1);
                    my = state.gazePos{1}(2);
                end
            else
                [mx, my, buttons] = GetMouse(w);
            end
        else
            % 벤치마크 모드에서는 마우스를 조회하지 않고 간단한 사인 운동만
            % 수행합니다:
            mx=500 + 500*sin(ncount/10); my=300;
        end

        % 시선 위치가 바뀐 경우에만 다시 그립니다:
        if (mx~=mxold || my~=myold)
            % 소스 및 대상 rect의 위치와 크기를 계산하고, 필요하면
            % 잘라 냅니다...
            myrect=[mx-ms my-ms mx+ms+1 my+ms+1]; % dRect를 현재 마우스 위치 중앙에 맞춥니다
            dRect = ClipRect(myrect,ctRect);
            sRect=OffsetRect(dRect, -dx, -dy);

            % 대상 rect가 유효한가요?
            if ~IsEmptyRect(dRect)
                % 예. 현재 프레임용 이미지를 그립니다:

                % 1단계: alpha 마스크를 backbuffer에 그립니다. 마스크는
                % 중심 시야(foveation)를 위한 aperture를 정의합니다. 응시
                % 중심의 alpha 값은 0입니다. alpha 값은 응시 중심에서 멀어질수록
                % 가우시안 함수에 따라 커지며 aperture 가장자리에서 255에
                % 가까워집니다...
                Screen('BlendFunction', w, GL_ONE, GL_ZERO);
                Screen('DrawTexture', w, masktex, [], myrect);

                % 2단계: 주변부 이미지를 그립니다. backbuffer의 alpha 값이
                % 255이거나 높은 곳에만 그려지므로 중심 시야 영역(alpha 값이
                % 낮거나 0인 곳)은 그대로 남습니다. 각 픽셀의 색상 값을
                % backbuffer의 해당 alpha 값으로 가중치를 주는 방식입니다
                % (GL_DST_ALPHA).
                Screen('BlendFunction', w, GL_DST_ALPHA, GL_ZERO);
                Screen('DrawTexture', w, nonfoveatex, [], ctRect);

                % 3단계: 중심 시야 이미지를 그리되, backbuffer의 alpha 값이
                % 0이거나 낮은 곳에만 그립니다. 각 색상 값에 1에서 backbuffer의
                % 해당 alpha 값을 뺀 값으로 가중치를 주는 방식입니다
                % (GL_ONE_MINUS_DST_ALPHA).
                Screen('BlendFunction', w, GL_ONE_MINUS_DST_ALPHA, GL_ONE);
                Screen('DrawTexture', w, foveatex, sRect, dRect);

                % 최종 결과를 화면에 표시합니다. 이때 그리기 표면도 검은
                % 배경색과 alpha 값 0으로 다시 지워집니다.
                % 참고로 clearmode=2를 사용합니다. 이 모드는 backbuffer를
                % 지우지 않지만, 이런 종류의 자극에는 지울 필요가 없고 더 높은
                % refresh rate를 위해 2 msec의 여유를 더 줍니다! 벤치마크
                % 목적으로는 hurryup이 1일 때 retrace 동기화를 끕니다.
                vbl = Screen('Flip', w, 0, 2, 2*hurryup);
                if hurryup
                    vbl = GetSecs; %#ok<UNRCH>
                end
                tavg = tavg + (vbl-oldvbl);
                oldvbl=vbl;
                ncount = ncount + 1;
            end
        end

        % 마지막 시선 위치를 기록합니다:
        mxold=mx;
        myold=my;

        % 시스템에 과부하를 주지 않도록 실시간 우선순위에서도 루프마다
        % 1 ms씩 기다립니다:
        WaitSecs(0.001);

        % 키 입력이나 마우스 클릭 시 데모를 중단합니다:
        if KbCheck || any(buttons) % 루프를 빠져나갑니다
            break;
        end
    end

    % 재미 삼아 마지막으로 전체 이미지를 표시합니다...
    Screen('BlendFunction', w, GL_ONE, GL_ZERO);
    Screen('DrawTexture', w, foveatex);
    Screen('Flip', w);

    % onscreen 및 offscreen 창을 닫는 같은 명령이 텍스처도 함께
    % 닫습니다.
    sca;
    ShowCursor;
    Priority(0);
    tavg = tavg / ncount * 1000;
    fprintf('End of GazeContingentDemo. Avg. redraw time is %f ms = %f Hz.\n\n', tavg, 1000 / tavg);
    return;
catch
    %이 "catch" 절은 위의 "try" 절에서 오류가 발생할 때 실행됩니다.
    % 중요한 점은 onscreen 창이 열려 있으면 닫는다는 것입니다.
    sca;
    ShowCursor;
    Priority(0);
    psychrethrow(psychlasterror);
end %try..catch..
