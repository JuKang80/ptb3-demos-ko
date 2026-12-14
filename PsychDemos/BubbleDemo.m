function BubbleDemo(mode, ms, myimgfile)
% BubbleDemo(mode, ms, myimgfile)
%
% 일반적인 bubble 디스플레이의 데모 구현입니다.
% 입력 이미지 하나를 받아 이미지 처리로 두 이미지를 만듭니다. 하나는 피험자가
% 응시하는 화면 위치(eye-tracker 기준)에 표시할 이미지이고, 다른 하나는 피험자
% 시야의 주변부(periphery)에 표시할 이미지입니다. 이 두 이미지는 가우시안 가중치
% 마스크(조리개, aperture)를 통해 서로 블렌딩됩니다. 마스크는 응시 시선의 중심에
% 위치하며 두 이미지 사이를 부드럽게 전환시켜 줍니다.
%
% 이 데모는 공간적 가우시안 가중치 마스크를 이용해 두 이미지를 합성하는 OpenGL
% Alpha 블렌딩의 응용을 보여줍니다. 합성은 그래픽 하드웨어가 수행합니다.
%
%
% 참고: PsychDemos, MovieDemo, DriftDemo

% HISTORY
%
% mm/dd/yy 
% 
%  7/23/05    mk      Derived it from Frans Cornelissens AlphaImageDemoOSX.

% 벤치마킹을 하려면 hurryup = 1로 설정하십시오. 이 경우 retrace 동기화가
% 비활성화되어 최대 refresh rate를 얻을 수 있습니다.
hurryup=0;

% 기본 모드를 컬러 대비 회색으로 설정합니다.
if nargin < 1
    mode = 1;
end;

% 기본 조리개(aperture) 크기를 2*200 x 2*200 픽셀로 설정합니다.
if nargin < 2
    ms=200;
end;

basepath = [ PsychtoolboxRoot 'PsychDemos' filesep ];

% 특별한 이미지를 지정하지 않으면 기본 데모 이미지를 사용합니다.
if nargin < 3
    myimgfile= [basepath 'konijntjes1024x768.jpg'];
end;

myblurimgfile= [basepath 'konijntjes1024x768blur.jpg'];
mygrayimgfile= [basepath 'konijntjes1024x768gray.jpg'];

try
    fprintf('BubbleDemo (%s)\n', datestr(now));
    fprintf('Press a key or click on mouse to stop demo.\n');
    
    % 이 스크립트는 OpenGL 기반 버전의 Psychtoolbox에서만 제공되는 명령을
    % 호출합니다. (지금까지는 OS X Psychtoolbox만 OpenGL 기반입니다.)
    % OpenGL Psychtoolbox가 없는 컴퓨터에서 이 스크립트를 실행하려 하면
    % Psychtoolbox 명령 AssertOpenGL이 오류 메시지를 냅니다.
    AssertOpenGL;

    % 화면 목록을 가져오고 화면 번호가 가장 큰 화면을 선택합니다.
    % 화면 0은 정의상 메뉴 바가 있는 디스플레이입니다. 모니터 두 대가 연결된
    % 경우 보통 메뉴 바가 없는 쪽을 자극 표시용 화면으로 씁니다. 화면 번호가
    % 가장 큰 디스플레이를 고르는 것이 자극을 표시할 위치에 대한 가장 좋은
    % 추측입니다.
    screenNumber=max(Screen('Screens'));

    % 더블 버퍼 전체 화면 창을 엽니다.
    [w, wRect]=Screen('OpenWindow',screenNumber, 0,[],32,2);

    % 흰색과 검정색에 해당하는 색상 값을 찾습니다. OS X에서는 현재 true color만
    % 지원하므로 스칼라 색상 인자에 대해 검정색은 항상 0이고 흰색은 255이지만,
    % 이 규칙은 다른 플랫폼에서는 성립하지 않으며, OS X에서도 다른 색심도 모드를
    % 추가하면 더는 성립하지 않을 것입니다.
    white=WhiteIndex(screenNumber);
    black=BlackIndex(screenNumber);
    gray=GrayIndex(screenNumber); % 기본적으로 화면의 평균 회색 값을 반환합니다

    % 배경색을 회색으로 설정합니다:
    backgroundcolor = gray;
    
    % 이미지 파일을 불러옵니다:
    fprintf('Using image ''%s''\n', myimgfile);
    imdata=imread(myimgfile);
    imdatablur=imread(myblurimgfile);
    imdatagray=imread(mygrayimgfile);
    
    %     이미지가 화면 크기보다 크면 잘라냅니다. maketexture에는 이미지 스케일링
    %     기능이 없습니다.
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

    % imdata는 이미지를 잘라낸 버전입니다.
    imdata=imdata(1+ct:iy-cb, 1+cl:ix-cr,:);
    imdatablur=imdatablur(1+ct:iy-cb, 1+cl:ix-cr,:);
    imdatagray=imdatagray(1+ct:iy-cb, 1+cl:ix-cr,:);
    
    % 중심와(fovea) 영역과 주변부(periphery)용 이미지를 계산합니다:
    switch (mode)
        case 1
            % 모드 1:
            % Fovea에는 원본 이미지 데이터가 들어갑니다:
            foveaimdata = imdata;
            % 주변부에는 그레이스케일 버전이 들어갑니다:
            peripheryimdata = imdatagray;
        case 2
            % Fovea에는 원본 이미지 데이터가 들어갑니다:
            foveaimdata = imdata;
            % 주변부에는 흐린(blur) 버전이 들어갑니다:
            peripheryimdata = imdatablur;
        case 3
            % Fovea에는 색상 반전 이미지 데이터가 들어갑니다:
            foveaimdata(:,:,:) = 255 - imdata(:,:,:);
            % 주변부에는 원본 데이터가 들어갑니다:
            peripheryimdata = imdata;             
        case 4
            % 테스트 케이스: 화면에 foveated 영역이 전혀 보이지 않아야 합니다.
            % 이는 블렌딩의 기본적인 정확성 테스트입니다.
            foveaimdata = imdata;
            peripheryimdata = imdata;             
        otherwise
            % 알 수 없는 모드입니다! 강제로 중단합니다:
            fprintf('Invalid mode provided!');
            abortthisbeast
    end;
    
    % Foveated 영역용 텍스처를 만듭니다:
    foveatex=Screen('MakeTexture', w, foveaimdata);
    tRect=Screen('Rect', foveatex);

    % 주변부(비 foveated) 영역용 텍스처를 만듭니다:
    nonfoveatex=Screen('MakeTexture', w, peripheryimdata);
    [ctRect, dx, dy]=CenterRect(tRect, wRect);

    % 투명도 마스크로 사용할 Luminance+Alpha 행렬을 만듭니다:
    % 레이어 1(Luminance)은 'backgroundcolor'로 채웁니다.
    transLayer=2;
    [x,y]=meshgrid(-ms:ms, -ms:ms);
    maskblob=ones(2*ms+1, 2*ms+1, transLayer) * 0;
    % 레이어 2(투명도, 즉 Alpha)는 가우시안 투명 마스크로 채웁니다.
    xsd=ms/3.2;
    ysd=ms/3.2;
    maskblob(:,:,transLayer)=round(exp(-((x/xsd).^2)-((y/ysd).^2))*255);
    
    % 투명도 마스크 텍스처 하나를 만듭니다:
    masktex=Screen('MakeTexture', w, maskblob);
    mRect=Screen('Rect', masktex);

    fprintf('Size image texture: %d x %d\n', RectWidth(tRect), RectHeight(tRect));
    fprintf('Size  mask texture: %d x %d\n', RectWidth(mRect), RectHeight(mRect));

    % 배경색을 'backgroundcolor'로 설정하고 초기 Flip으로 빈 화면을 표시합니다:
    Screen('FillRect', w, backgroundcolor);
    Screen('Flip', w);

    % 마우스 커서 위치가 응시 위치(고정 시선의 중심)를 정의해 eye-tracker의
    % (x,y) 입력을 흉내 냅니다. 커서를 처음에는 화면 중앙에 둡니다:
    [a,b]=WindowCenter(w);
    WaitSetMouse(a,b,0); % 커서를 설정하고 적용될 때까지 기다립니다
    
    HideCursor;
    buttons=0;

    priorityLevel=MaxPriority(w);
    Priority(priorityLevel);

    % 키보드의 모든 키가 떼어질 때까지 기다립니다:
    KbReleaseWait;

    mxold=0;
    myold=0;
    
    Screen('BlendFunction', w, GL_ONE, GL_ZERO);
    Screen('FillRect', w, [128 128 128 0]); 

    oldvbl=Screen('Flip', w);
    tavg = 0;
    ncount = 0;
    
    % 무한 표시 루프: "응시 위치"가 바뀔 때마다 화면을 갱신합니다. 루프는
    % 키보드 입력이나 마우스 클릭이 있으면 중단됩니다.
    while (ncount < 10000)        
        % 시스템에 실시간 우선순위로 과부하가 걸리지 않도록 매 루프 반복마다
        % 1 ms씩 기다립니다:
        WaitSecs(0.001);
        
        % 현재 마우스 커서 위치를 조회합니다(우리의 "의사 eye-tracker").
        % (mx,my)가 응시 위치입니다.
        if (hurryup==0)
            [mx, my, buttons]=GetMouse(w);
        else
            % mx=500 + 500*sin(GetSecs()); my=300;
            mx=500 + 500*sin(ncount/10); my=300;
        end;
        
        % 응시 위치가 바뀐 경우에만 다시 그립니다:
        if (mx~=mxold || my~=myold)            
            % 필요하면 원본·대상 직사각형의 위치와 크기를 계산하고 잘라냅니다...
            myrect=[mx-ms my-ms mx+ms+1 my+ms+1]; % dRect를 현재 마우스 위치에 맞춰 중앙 정렬
            dRect = ClipRect(myrect,ctRect);
            sRect=OffsetRect(dRect, -dx, -dy);

            % 유효한 대상 직사각형인가요?
            if ~IsEmptyRect(dRect)
                % 예! 현재 프레임용 이미지를 그립니다:
                
                % 단계 1: alpha 마스크를 백버퍼에 그립니다. 이 마스크가 foveation용
                % 조리개를 정의합니다. 응시 중심의 alpha 값은 0입니다. alpha 값은
                % 응시 중심에서 멀어질수록 가우시안 함수에 따라 커지며 조리개
                % 경계에서 255에 가까워집니다...
                Screen('BlendFunction', w, GL_ONE, GL_ONE);
                Screen('DrawTexture', w, masktex, [], myrect, 0, 0);
                Screen('DrawTexture', w, masktex, [], OffsetRect(myrect, ms, 0), 0, 0);

                % 단계 2: 주변부 이미지를 그립니다. 백버퍼의 alpha 값이 255이거나
                % 높은 곳에만 그려지며 foveated 영역(alpha 값이 낮거나 0인 곳)은
                % 건드리지 않습니다. 각 픽셀의 색상 값을 백버퍼의 해당 alpha 값
                % (GL_DST_ALPHA)으로 가중해 이 작업을 수행합니다.
                Screen('BlendFunction', w, GL_DST_ALPHA, GL_ZERO);
                Screen('DrawTexture', w, foveatex, [], ctRect, 0);

                % 단계 3: foveated 이미지를 그립니다. 백버퍼의 alpha 값이 0이거나
                % 낮은 곳에만 그려집니다. 각 색상 값을 1에서 백버퍼의 해당 alpha
                % 값을 뺀 값(GL_ONE_MINUS_DST_ALPHA)으로 가중해 이 작업을 수행합니다.
                Screen('BlendFunction', w, GL_ONE_MINUS_DST_ALPHA, GL_ONE);
                Screen('DrawTexture', w, nonfoveatex, [], ctRect, 0, 0);
                %Screen('FillRect', w, [128 128 128], ctRect);
                % 최종 결과를 화면에 표시합니다. 이 명령은 그리기 표면을 검은 배경색과
                % alpha 값 0으로 되돌립니다.
                % 실제로는... clearmode=2를 사용합니다. 이 모드는 백버퍼를 지우지 않지만,
                % 이런 자극에서는 지울 필요가 없고, 더 높은 refresh rate를 위해 2 msec의
                % 여유를 확보해 줍니다! 벤치마킹 목적으로...
                vbl = Screen('Flip', w, 0, 0, 2*hurryup);
                vbl = GetSecs;
                tavg = tavg + (vbl-oldvbl);
                oldvbl=vbl;
                ncount = ncount + 1;
            end;
        end;

        % 마지막 응시 위치를 기록합니다:
        mxold=mx;
        myold=my;

        % 키 입력이나 마우스 클릭이 있으면 데모를 중단합니다:
        if KbCheck || any(buttons) % break out of loop
            break;
        end;
    end;

    % 재미삼아 마지막으로 전체 이미지를 표시합니다...
    Screen('BlendFunction', w, GL_ONE, GL_ZERO);
    Screen('DrawTexture', w, foveatex);
    Screen('Flip', w);
    
    % 온스크린 창과 오프스크린 창을 닫는 같은 명령이 텍스처도 닫습니다.
    sca;
    ShowCursor;
    Priority(0);
    tavg = tavg / ncount * 1000;
    fprintf('End of BubbleDemo. Avg. redraw time is %f ms = %f Hz.\n\n', tavg, 1000 / tavg);

catch
    % 이 "catch" 절은 위의 "try" 절에서 오류가 발생했을 때 실행됩니다.
    % 중요한 점은 열려 있으면 온스크린 창을 닫는다는 것입니다.
    sca;
    ShowCursor;
    Priority(0);
    psychrethrow(psychlasterror);
end %try..catch..
