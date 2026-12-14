function AlphaImageDemo
% AlphaImageDemo
%
% Screen('DrawTexture') 명령을 사용해, 마우스 커서 위치에 고정된
% 가우시안 마스크 이미지를 표시합니다.
%
% 가우시안 투명도 마스크로 가려진 이미지를 표시하여 OpenGL Alpha 블렌딩을
% 어떻게 활용하는지 보여 줍니다.
%
% 각 프레임마다 먼저 이미지를 그리고, 그 위에 투명도 마스크 역할을 하는
% Texture를 덮어 그려 이미지의 일부만 남깁니다.
%
% 여기서는 이미지를 담은 Texture 하나와 마스크를 정의하는 Texture 하나,
% 이렇게 두 개의 Texture만 사용한다는 점에 유의하세요.
%
% 함께 보기: PsychDemos, MovieDemo, DriftDemo

% HISTORY
%
% mm/dd/yy 
% 
%  6/28/04    awi     Adapted from Denis Pelli's DriftDemo.m for OS 9
%  7/18/04    awi     Added Priority call.  Fixed.
%  9/8/04     awi     Added Try/Catch, cosmetic changes to comments and see also.
%  1/4/05     mk      Adapted from awi's DriftDemoOSX.
%  24/1/05    fwc     Adapted from AlphaImageDriftDemoOSX, bug in
%                     drawtexture prevents it from doing what I really want
%  28/1/05    fwc     Yeah, works great now after bug was removed from
%                     drawtexture by mk, cleaned up code
%  02/07/05   fwc     slightly simplified demo by removing some options
%                       such as automode
%  3/30/05    awi     Added 'BlendFunction' call to set alpha blending mode
%                     The default alpha blending mode for Screen has
%                     changed, this added call sets it to the previous
%                     default.
%  4/23/05    mk      Small modifications to make it compatible with
%                     "normal" Screen.mexmac.
%  12/31/05   mk      Small modifications to make it compatible with Matlab-5
%  10/14/06   dhb     Rename without OSX bit.  Fewer warnings.
%             dhb     More comments, cleaned.

% 표준 코딩 관행에 따라 try/catch를 사용해 오류가 나도 정리(cleanup)가 되도록 합니다.
try
    % 이 스크립트는 OpenGL 기반 Psychtoolbox에서만 사용할 수 있는 명령을 호출합니다.
    % AssertOpenGL은 OpenGL Psychtoolbox가 없는 컴퓨터에서 이 스크립트를 실행하려 하면
    % 오류 메시지를 냅니다.
    AssertOpenGL;

    % Screen은 창을 열 때 구성과 성능을 많이 점검하며, 그 과정에서
    % 상세한 정보를 상당히 많이 출력합니다. 아래 명령들은 그런 점검 출력을
    % 억제해 데모가 곧바로 실행되도록 합니다. 상세한 점검을 하는 방법은
    % ScreenTest를 예로 들어 보세요.
	oldVisualDebugLevel = Screen('Preference', 'VisualDebugLevel', 3);
    oldSupressAllWarnings = Screen('Preference', 'SuppressAllWarnings', 1);
    
    % 명령 창에 인사말을 출력합니다
    fprintf('\nAlphaImageDemo\n');
    
    % 화면 목록을 가져와 화면 번호가 가장 큰 화면을 선택합니다.
    % 화면 0은 정의상 메뉴 막대가 있는 디스플레이입니다. 모니터 두 대를 연결한 경우
    % 보통 메뉴 막대가 없는 쪽을 자극 표시용 화면으로 사용합니다. 화면 번호가 가장 큰
    % 디스플레이를 고르는 것이 자극을 어디에 표시할지에 대한 가장 좋은 추정입니다.
    screenNumber=max(Screen('Screens'));

    % 더블 버퍼링되는 전체 화면 창을 열고, 회색 배경과
    % 전면/후면 버퍼를 그립니다.
    [w, wRect]=Screen('OpenWindow',screenNumber, 0,[],32,2);
    Screen(w,'BlendFunction',GL_SRC_ALPHA, GL_ONE_MINUS_SRC_ALPHA);

    % 흰색과 검은색에 해당하는 색상 값을 찾습니다.
    black=BlackIndex(screenNumber);
    gray=GrayIndex(screenNumber); 

    % 이미지를 불러와, MATLAB 행렬에 저장된 데이터를 'MakeTexture'로
    % Psychtoolbox OpenGL Texture로 변환합니다.
    myimgfile = [ PsychtoolboxRoot 'PsychDemos' filesep 'AlphaImageDemo' filesep 'konijntjes1024x768.jpg'];
    fprintf('Using image ''%s''\n', myimgfile);
    imdata=imread(myimgfile);
    
    % 이미지가 화면 크기보다 크면 잘라 냅니다. maketexture에서는
    % 이미지 크기 조정이 되지 않습니다.
    [iy, ix, iz]=size(imdata); %#ok<NASGU>
    [wW, wH]=WindowSize(w);
    if ix>wW || iy>wH
        fprintf('Image size exceeds screen size\n');
        fprintf('Image will be cropped\n');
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

    % Texture와 rect 준비
    imagetex=Screen('MakeTexture', w, imdata(1+ct:iy-cb, 1+cl:ix-cr,:));
    tRect=Screen('Rect', imagetex);
    [ctRect, dx, dy]=CenterRect(tRect, wRect);

    % 투명도 마스크로 사용할 Luminance+Alpha 행렬을 만듭니다.
    % Layer 1(Luminance)은 배경의 휘도 값 'gray'로 채웁니다.
    ms=100;
    transLayer=2;
    [x,y]=meshgrid(-ms:ms, -ms:ms);
    maskblob=uint8(ones(2*ms+1, 2*ms+1, transLayer) * gray);
    size(maskblob);
    
    % Layer 2(투명도, 즉 Alpha)는 가우시안 투명도 마스크로 채웁니다.
    xsd=ms/2.0;
    ysd=ms/2.0;
    maskblob(:,:,transLayer)=uint8(round(255 - exp(-((x/xsd).^2)-((y/ysd).^2))*255));
    
    % 단일 투명도 마스크 Texture를 만듭니다
    masktex=Screen('MakeTexture', w, maskblob);
    mRect=Screen('Rect', masktex);
    fprintf('Size image texture: %d x %d\n', RectWidth(tRect), RectHeight(tRect));
    fprintf('Size  mask texture: %d x %d\n', RectWidth(mRect), RectHeight(mRect));

    % 화면 비우기
    Screen('FillRect',w, uint8(gray));
    Screen('Flip', w);

    % 마우스 위치를 화면 중앙으로 초기화
    [a,b]=WindowCenter(w);
    SetMouse(a,b,screenNumber); 
    HideCursor;

    % 속도를 위해 우선순위를 높입니다
	priorityLevel=MaxPriority(w);
    Priority(priorityLevel);
    
    % Texture 미리 불러오기(pre-load)
    Screen('DrawTexture', w, imagetex);
    Screen('DrawTexture', w, masktex);
    Screen('FillRect',w, gray);
    Screen('Flip', w);
    
    % 메인 마우스 추적 루프
    mxold=0;
    myold=0;
    while (1)
        % 시스템에 과부하가 걸리지 않도록 루프를 한 번 돌 때마다
        % 최소 10ms를 기다립니다(실시간 우선순위 상태이므로):
        WaitSecs(0.01);

        % 마우스가 움직였을 때만 다시 그립니다:
        [mx, my, buttons]=GetMouse(screenNumber);
        if (mx~=mxold || my~=myold)
            myrect=[mx-ms my-ms mx+ms+1 my+ms+1]; % 현재 마우스 위치를 중심으로 dRect를 맞춥니다
            dRect = ClipRect(myrect,ctRect);
            sRect=OffsetRect(dRect, -dx, -dy);

            if ~IsEmptyRect(dRect)
                % 현재 프레임의 이미지를 그립니다:
                Screen('DrawTexture', w, imagetex, sRect, dRect);
                
                % 가우시안 Alpha 마스크로 덮어 그려(따라서 Alpha 블렌딩) 처리합니다:
                Screen('DrawTexture', w, masktex, [], myrect);
                
                % 사용자에게 종료 방법을 알려 주는 유용한 정보:
                Screen('DrawText', w, 'Move mouse to see different parts of image through mask.  Click mouse to exit.', 20, 20, black);
                
                % 결과를 화면에 표시합니다:
                Screen('Flip', w);
            end
        end
        mxold=mx;
        myold=my;

        % 마우스를 클릭하면 루프를 빠져나갑니다
        if find(buttons) 
            break;
        end
    end

    % 화면 창과 오프스크린 창을 닫는 명령이
    % Texture도 함께 닫습니다.
    sca;
    ShowCursor;
    Priority(0);
    
    % 환경 설정 복원
    Screen('Preference', 'VisualDebugLevel', oldVisualDebugLevel);
    Screen('Preference', 'SuppressAllWarnings', oldSupressAllWarnings);
    
% 위 "try" 구역에서 오류가 발생하면 이 "catch" 구역이 실행됩니다.
% 중요한 점은 열려 있는 온스크린 창을 여기서 닫는다는 것입니다.
catch

    sca;
    ShowCursor;
    Priority(0);
    
    % 환경 설정 복원
    Screen('Preference', 'VisualDebugLevel', oldVisualDebugLevel);
    Screen('Preference', 'SuppressAllWarnings', oldSupressAllWarnings);
    
    psychrethrow(psychlasterror);
end
