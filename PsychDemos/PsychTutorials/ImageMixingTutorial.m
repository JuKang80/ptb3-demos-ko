function ImageMixingTutorial(mode, ms, myimgfile)
% ImageMixingTutorial([mode=1][, ms=200][, myimgfile])
%
% ImageMixingTutorial은 Alpha 블렌딩, 오프스크린 창(offscreen window),
% 그리고 몇 가지 기본적인 이미지 처리 shader를 조합해 두 이미지를
% 합성하는 방법을 보여 줍니다. 여기서는 "mix weight mask"(일명 alpha mask)를
% 쓰는데, 이 마스크 자체가 DrawTexture, shader를 적용한 DrawTexture,
% FillRect 같은 Screen() 그리기 명령으로 동적으로 갱신됩니다. 덕분에
% 시선 연동(gaze contingent) 디스플레이를 새롭게 만들거나 양안 격투
% (binocular rivalry) 자극을 동적으로 바꾸는 등 흥미로운 응용이 가능합니다.
%
% 기본 동작 원리는 다음과 같습니다:
%
% 1. 픽셀마다 섞는 가중치가 담긴 alpha blend mask를 저장할 오프스크린 창을
%    하나 만듭니다(코드의 "masktex").
%
% 2. 오프스크린 창은 섞는 가중치를 *휘도(luminance)* 채널에 저장합니다
%    (기술적인 이유로 빨간색 채널과 같습니다). 이렇게 하면 회색조 휘도 값
%    (휘도 == 빨강 == 초록 == 파랑)이 곧바로 "섞는 가중치"를 나타냅니다.
%    이 데모는 정규화된 0~1 색상 범위를 사용하므로("PsychDefaultSetup(2)"),
%    0~1 범위의 회색조 값(검은색에서 흰색)이 0~1 범위의 mix weight와 그대로
%    대응합니다. 따라서 alpha blending을 깊이 고민하지 않고도 평소처럼
%    Screen() 2D 그리기 명령으로 회색조 이미지를 오프스크린 창에 그려
%    mix weight mask로 쓸 수 있습니다. 모든 그리기 명령을 활용해 오프스크린
%    창의 회색조 이미지를 빠르게 동적으로 갱신하거나 다시 그려서, 시시각각
%    변하는 mix weight mask를 만들 수 있습니다.
%
% 3. shader를 사용해 오프스크린 창의 회색조 이미지를 alpha mask로 변환하고,
%    그 alpha mask를 온스크린 창의 framebuffer에 그립니다. 이렇게 하면
%    온스크린 창의 alpha 채널이 실제 자극 이미지를 섞기 위한 원하는
%    mix weight mask 값으로 설정됩니다.
%
% 4. Alpha blending을 사용해 두 대상 자극 이미지를 그리면서, 2단계에서
%    동적으로 만든 회색조 가중치 마스크로부터 3단계에서 만든 alpha 채널에
%    따라 두 이미지를 섞습니다.
%
% 5. 최종 합성 자극(예: 양안 격투 자극)을 피험자에게 보여 주고, 2단계부터
%    다시 반복합니다.
%
% 이 데모에서는 이러한 alpha mix weight를 더 자연스럽게 표현하는 0~1 범위의
% 정규화 색상 범위를 사용하는 방법을 보여 줍니다. 또한 'WeightedColorComponentSum'
% shader를 사용해 최대 4개의 마스크를 하나의 weight mask로 점진적으로
% 합성(morph)하는 방법과, 다른 용도로는 창의 빨간색 채널 내용(회색조
% 이미지에서 휘도/회색조 채널과 같음)을 alpha 채널로 옮겨 위 3단계를
% 구현하는 방법을 보여 줍니다. 그리고 별도의 오프스크린 창과 alpha blending을
% 색다른 방식으로 조합해, mix weight mask를 만들고 갱신하는 과정과 그
% 마스크를 실제 자극 이미지 쌍에 적용하는 과정을 논리적으로 분리합니다.
% 이 방식은 단순한 시선 연동 디스플레이나 양안 격투 자극에는 꼭 필요하지
% 않습니다(더 간단한 방법은 GazeContingentDemo / GazeContingentTutorial /
% BubbleDemo 참고). 하지만 복잡한 mix mask가 필요하거나 복잡하게 동적으로
% 갱신되는 mix mask가 필요한 자극에는 유리합니다. 구현 복잡도를 줄이고
% 자극 구현자 입장에서 더 자연스럽고 이해하기 쉬우며, alpha blending의
% 부작용에 대한 혼동이나 코딩 오류 가능성을 줄여 주기 때문입니다.
%
% 이 튜토리얼에서는 키보드의 여러 키를 눌러 이 방식의 처리 단계 사이를
% 전환하고 각 단계의 효과를 "실시간으로" 확인할 수 있으며, 마우스 커서를
% 붓처럼 사용해 동적인 마스크를 그릴 수도 있습니다. 절차적(procedural)
% shader, Texture 애니메이션, 그 밖의 Screen 그리기 기본 요소가 자동으로
% 동작하는 모습도 보여 줍니다.
%
% 이 튜토리얼은 활용 가능성이 크지만, 특정 패러다임에 맞게 상당히 손볼
% 필요가 있고 코드를 꼼꼼히 읽어야 합니다.
%
% 훨씬 단순한 데모와 응용 예가 궁금하다면 Natalia Zaretskaya가 작성·기여한
% SimpleImageMixingDemo.m을 참고하세요.
% ___________________________________________________________________

% HISTORY
% 11-Nov-2014 mk   Written.

% 0.0~1.0 정규화 범위의 새 방식 색상 지정을 사용합니다:
PsychDefaultSetup(2);

% 색상/회색조 모드의 기본값을 설정합니다.
if nargin < 1
    mode = 1;
end

% 기본 aperture 크기를 2*200 x 2*200 픽셀로 설정합니다.
if nargin < 2
    ms=200;
end

% 데모 이미지들이 있는 기본 경로를 지정합니다:
basepath = [ PsychtoolboxRoot 'PsychDemos' filesep ];

% 별도로 지정한 이미지가 없으면 기본 데모 이미지를 사용합니다.
if nargin < 3
    myimgfile= [basepath 'konijntjes1024x768.jpg'];
end

myblurimgfile= [basepath 'konijntjes1024x768blur.jpg'];
mygrayimgfile= [basepath 'konijntjes1024x768gray.jpg'];

try
    % 배경색을 검은색(강도 0)으로 설정합니다:
    backgroundcolor = 0.0;

    % 화면 목록을 가져와 화면 번호가 가장 큰 화면을 선택합니다.
    screenNumber=max(Screen('Screens'));

    % 더블 버퍼링되는 전체 화면 창을 엽니다. 예전 0~255 범위 대신
    % 0.0~1.0 정규화 색상 형식으로 그리도록 PsychImaging()을 사용합니다:
    [w, wRect] = PsychImaging('OpenWindow', screenNumber, backgroundcolor);

    % 온스크린 창과 같은 크기의 오프스크린 창을 엽니다. 나중에 두 이미지를
    % 섞을 때 쓸 alpha/mixing weight 채널을 정의하는 데 사용합니다:
    masktex = Screen('OpenOffscreenWindow', w, [0 0 0 0]);
    DrawFormattedText(masktex, 'Draw something into the mask with the mouse!', 'center', 40, [1 1 1 1]);
    Screen('TextSize', masktex, 256);

    % 이미지 파일을 불러옵니다:
    fprintf('Using image ''%s''\n', myimgfile);
    imdata=imread(myimgfile);
    imdatablur=imread(myblurimgfile);
    imdatagray=imread(mygrayimgfile);

    % 이미지가 화면보다 크면 잘라 냅니다. maketexture에는 이미지 크기
    % 조정(scaling) 기능이 없습니다:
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

    % imdataXXX는 잘라 낸 이미지 버전입니다.
    imdata=imdata(1+ct:iy-cb, 1+cl:ix-cr,:);
    imdatablur=imdatablur(1+ct:iy-cb, 1+cl:ix-cr,:);
    imdatagray=imdatagray(1+ct:iy-cb, 1+cl:ix-cr,:);

    % 중심와(fovea) 영역과 주변부(periphery)에 쓸 이미지를 계산합니다:
    switch (mode)
        case 1
            % 모드 1:
            % 중심와에는 원본 이미지 데이터가 들어갑니다:
            secondimdata = imdata;
            % 주변부에는 회색조 버전이 들어갑니다:
            firstimdata = imdatagray;
        case 2
            % 모드 2:
            % 중심와에는 원본 이미지 데이터가 들어갑니다:
            secondimdata = imdata;
            % 주변부에는 흐린(blur) 버전이 들어갑니다:
            firstimdata = imdatablur;
        case 3
            % 모드 3:
            % 중심와에는 색상 반전(color-inverted) 이미지 데이터가 들어갑니다:
            secondimdata(:,:,:) = 255 - imdata(:,:,:);
            % 주변부에는 원본 데이터가 들어갑니다:
            firstimdata = imdata;
        case 4
            % 테스트용 모드: 화면에 중심와 영역이 전혀 보이지 않아야
            % 합니다. 블렌딩의 기본적인 정확성 검사입니다.
            secondimdata = imdata;
            firstimdata = imdata;
        case 5
            secondimdata = imdata;
            firstimdata = imread([basepath 'PsychExampleExperiments/OldNewRecognition/stims/stim3.jpg']);
        otherwise
            % 알 수 없는 모드입니다! 강제로 실행을 중단합니다:
            fprintf('Invalid mode provided!');
            abortthisbeast
    end

    % 첫 번째 이미지의 Texture를 만듭니다:
    firstImage=Screen('MakeTexture', w, firstimdata);

    % 두 번째 이미지의 Texture를 만듭니다:
    secondImage=Screen('MakeTexture', w, secondimdata);

    % 두 레이어(Luminance + Alpha)로 된 행렬을 만들어 "가우시안" 투명도
    % (또는 mixing weight) 브러시로 씁니다. 1번 레이어(Luminance)는 휘도 값
    % 1.0(흰색)으로 채워집니다. ones() 함수가 두 레이어를 먼저 1.0으로
    % 채워 주므로 이 용도에 딱 맞습니다:
    [x,y] = meshgrid(-ms:ms, -ms:ms);
    maskblob = ones(2*ms+1, 2*ms+1, 2);

    % 이제 2번 레이어(투명도, 즉 Alpha)를 가우시안 투명도/mixing mask로
    % 채우거나 덮어씁니다.
    xsd = ms / 2.2;
    ysd = ms / 2.2;
    maskblob(:,:,2) = exp(-((x / xsd).^2) - ((y / ysd).^2));

    % 나중에 "mask brush"를 시각화하기 위한 용도로, alpha를 luminance에도
    % 복사합니다:
    maskblob(:,:,1) = maskblob(:,:,2);

    % 단일 투명도 마스크 Texture를 만듭니다:
    gaussbrush = Screen('MakeTexture', w, maskblob);

    % 빈 화면을 보여 주기 위해 처음 한 번 Flip합니다:
    Screen('Flip', w);

    % 마우스 커서 위치가 그리기 위치를 정합니다. 커서는 처음에 화면 중앙에
    % 두되, 화면에는 보이지 않게 숨깁니다:
    [a,b] = RectCenter(wRect);
    SetMouse(a,b,screenNumber);

    % 키보드의 모든 키가 떼어질 때까지 기다립니다:
    KbReleaseWait;

    % 첫 번째 이미지를 보여 줍니다:
    Screen('DrawTexture', w, firstImage);
    Screen('TextSize', w, 24);
    DrawFormattedText(w, 'Step1: Create first texture:\nPress a key to continue\n', 0, 40, 1, 50);
    Screen('Flip', w);

    % 마우스 클릭을 기다립니다:
    KbStrokeWait;

    % 두 번째 이미지를 보여 줍니다:
    Screen('DrawTexture', w, secondImage);
    Screen('TextSize', w, 24);
    DrawFormattedText(w, 'Step2: Create second texture:\nPress a key to continue\n', 0, 40, 1, 50);
    Screen('Flip', w);
    KbStrokeWait;

    coverage = 0.25;
    mode = 0;
    brushtype = 0;
    startAngle = 0;
    imgRect = CenterRect(Screen('Rect', firstImage), wRect);
    cRect = OffsetRect([0 0 300 300], imgRect(RectLeft), imgRect(RectTop));

    % 지지 영역(support)이 300 x 300 픽셀이고 RGBA 색상 오프셋이 0.5인,
    % 절차적 sine grating Texture를 만듭니다:
    gratingtex = CreateProceduralSineGrating(w, 300, 300, [0.5 0.5 0.5 0.5]);
    gRect = OffsetRect([0 0 300 300], imgRect(RectLeft), imgRect(RectTop) + 300);
    phase = 0;

    % Texture의 최대 4개 입력 채널을 가중 선형 조합으로 합칠 수 있는 shader를
    % 만듭니다. 가중치는 'DrawTexture'의 modulateColor 파라미터로 지정합니다.
    % 이 shader는 morphedAlphaTexture에 저장된 최대 4개의 alpha mask 사이를
    % 점진적으로 합성(morph)할 때 사용합니다.
    minimorphshader = CreateSinglePassImageProcessingShader(w, 'WeightedColorComponentSum');
    
    % 서로 morph할 alpha mask들을 담은 Texture를 만듭니다.
    %
    % 가우시안 덩어리(blob) 하나가 담긴 단일 채널 "luminance" Texture만 만듭니다.
    % 이 Texture를 다음처럼 사용하면 all-zero 레이어, all-one 레이어,
    % "maskblob" 가우시안 모양 레이어 사이를 "morph"할 수 있습니다. 다만
    % 여기서는 조금 최적화할 수 있습니다. all-zero 레이어는 굳이 필요 없습니다.
    % 어떤 값에든 0을 곱하면 항상 0이 되므로(0 * x == 0, x는 임의 값) 저절로
    % 얻어지기 때문입니다. "single layer" luminance Texture는 우리 가우시안
    % 덩어리 모양을 저장합니다. 이제 "single layer luminance texture"는 자동으로
    % alpha 채널이 모두 1인 레이어로 초기화됩니다. 즉 1로 채워진 alpha 채널
    % (4번째 채널)을 암묵적으로 함께 갖고 있는 셈입니다. 실제로 morphTex는
    % 1~3번 레이어(빨강, 초록, 파랑)가 morphTargets의 luminance 값으로 채워지고
    % 4번 레이어는 1로 채워지므로, minimorphshader를 붙여 그리고 modulateColor를
    % [w, 0, 0, 1-w](w는 0.0~1.0 사이 이동)로 두면 maskblob 모양과 "상수 1 모양"
    % 사이를 간단히 morph할 수 있습니다. modulateColor를 [w, 0, 0, 0](w는
    % 0.0~1.0 사이 이동)로 두면 "상수 0 모양"과 morphTargets 모양 사이를
    % morph할 수 있습니다.
    % 이렇게 하려면 Texture를 그릴 때 minimorphshader를 사용해야 합니다. 편의를
    % 위해 여기에서 Texture에 minimorphshader를 미리 붙여 둡니다:
    ysd = ms / 1.5;
    xsd = ysd;
    morphTargets = 100 * exp( -((x / xsd).^2) - ((y / ysd).^2) );
    morphTex = Screen('MakeTexture', w, morphTargets, [], [], 2, [], minimorphshader);
    mRect = []; %OffsetRect(Screen('Rect', morphTex), imgRect(RectLeft), imgRect(RectTop) + 600);

    blobtex = CreateProceduralGaussBlob(w, 300, 300, [], 1);

    ESCAPE = KbName('ESCAPE');
    SPACE = KbName('space');
    LeftArrow = KbName('LeftArrow');

    while 1
        % 현재 마우스 커서 위치를 조회합니다:
        [mx, my, buttons]=GetMouse;

        % 키보드 입력을 확인합니다:
        [pressed secs keycode] = KbCheck;
        if pressed
            KbReleaseWait;

            % ESC 키를 누르면 데모를 종료합니다.
            if keycode(ESCAPE)
                break;
            end

            % 왼쪽 커서 키로 마스크의 "그리기 도구"를 바꿉니다:
            if keycode(LeftArrow)
                brushtype = mod(brushtype + 1, 3);
            end

            % SPACE 키로 표시 모드를 바꿉니다: 마스크, 중간 단계, 최종 자극
            if keycode(SPACE)
                mode = mod(mode + 1, 4);
            end
        end

        % --------------- alpha "mixing" mask Texture 갱신/그리기: -------------------

        % 가우시안 브러시 Texture의 목적지 사각형 위치와 크기를 계산합니다:
        dRect = CenterRectOnPoint(Screen('Rect', gaussbrush), mx, my);

        % 그리기/지우기용으로 눌린 마우스 버튼이 있나요?
        if any(buttons)
            % 있다면 alpha mask 이미지에 그립니다:

            % 어느 마우스 버튼인가요?
            if any(buttons(2:end))
                % 2번, 3번, ... 버튼: alpha를 0으로 덮어 그려 지웁니다:
                cfactor = 0;
                Screen('Blendfunction', masktex, GL_ONE, GL_ZERO);
            else
                % 첫 번째 버튼이거나 누른 버튼이 없음: 양의 alpha로 그리고 누적합니다:
                cfactor = 1;
                Screen('Blendfunction', masktex, GL_ONE, GL_ONE);
            end

            % 어떤 그리기 도구를 쓸까요?
            switch brushtype
                case 0,
                  % 가우시안 덩어리 Texture:
                  Screen('DrawTexture', masktex, gaussbrush, [], dRect, [], [], [], cfactor * [coverage coverage coverage coverage]);
                case 1,
                  % 타원:
                  Screen('FillOval', masktex, cfactor * [coverage coverage coverage coverage], CenterRectOnPoint([0 0 40 40], mx, my));
                case 2,
                  % Text는 그리기만 되고 지우기는 안 되므로 "지우기 모드"에서는 아무것도 하지 않습니다:
                  if cfactor > 0
                      % 그리기:
                      Screen('DrawText', masktex, 'Hello!', mx, my, [1 1 1 1]);
                  end
            end
        end

        % 그럴 필요는 없지만, 우리가 할 수 있다는 걸 보여 주려고 넣은 애니메이션입니다...
        Screen('Blendfunction', masktex, GL_ONE, GL_ZERO);

        Screen('FillRect', masktex, [0 0 0 0], cRect);
        startAngle = mod(startAngle + 2, 360);
        Screen('FillArc', masktex, [1 1 1 1], cRect, startAngle, 20);
        
        % 또 다른 불필요한 애니메이션 - 절차적 sine grating:
        amplitude = 0.5;
        freq = 5/360;
        angle = 0;
        Screen('DrawTexture', masktex, gratingtex, [], gRect, angle, [], [], [], [], [], [phase, freq, amplitude, 0]);
        
        % 그리고 하나 더 - all-zero에서 가우시안 덩어리, all-one으로 갔다가 다시 돌아오는 마스크 morph:
        if 0
            % 0 -> Blob -> 1 -> Blob -> 0
            morphValue = sin(((phase / 10) - 90) / 360 * 2 * pi) + 1;
            if morphValue < 1
                weights = [morphValue, 0, 0, 0];
            else
                eweight = morphValue - 1;
                weights = [1 - eweight, 0, 0, eweight];
            end
            Screen('DrawTexture', masktex, morphTex, [], mRect, [], [], [], weights);
        else
            % 0 -> Superblob -> 0
            morphValue = (sin(((phase / 10) - 90) / 360 * 2 * pi) + 1) / 2;
            weights = [morphValue, 0, 0, 0];
%            Screen('DrawTexture', masktex, morphTex, [], mRect, [], [], [], weights);
        end

        if 1
            % shader를 사용해 진폭과 표준편차를 조절할 수 있는 덩어리를 그립니다:
            % 파라미터 벡터 [amplitude, stddev, aspect, 0]:
            morphValue = (sin(((phase / 10) - 90) / 360 * 2 * pi) + 1) / 2;
            Screen('DrawTexture', masktex, blobtex, [], [], [], [], [], [], [], kPsychDontDoRotation, [morphValue * 10, 100, 1.0, 0]);
            %Screen('DrawTexture', masktex, morphTex, [], [], [], [], [], [], [], kPsychDontDoRotation, [1, 200 * morphValue, 1.0, 0]);
        end
        
        phase = phase + 4;

        % --------------- alpha "mixing" mask Texture를 사용해 실제 자극 갱신: -------------------

        % 1단계: alpha mask를 backbuffer에 그립니다.
        if mode > 0
            % masktex를 실제로 사용해 전환/혼합을 정의합니다:

            % 먼저 framebuffer를 backgroundcolor로 지웁니다. 이때 alpha
            % blending은 쓰지 않습니다(== GL_ONE, GL_ZERO). 모든 채널을 쓰기
            % 가능하게 [1 1 1 1]로 열어 두면 모든 픽셀이 올바른 시작 값으로
            % 지워집니다:
            Screen('BlendFunction', w, GL_ONE, GL_ZERO, [1 1 1 1]);
            Screen('FillRect', w, backgroundcolor);

            % 그다음 alpha blending을 끈 상태에서 mask Texture를 그리되,
            % *오직* alpha 채널에만 그립니다. RGB 색상 채널은 건드리지 않고
            % [R G B A] = [0 0 0 1] 채널 마스크를 사용해 alpha 채널에만
            % 그리기를 허용합니다. modulateColor = [1 0 0 0]과 minimorphshader를
            % 함께 쓰면 빨간색 채널이 alpha 채널로 복사됩니다. 빨간색 == 휘도이므로
            % masktex의 회색조 휘도 값이 최종 mask 가중치를 그대로 정의합니다.
            Screen('BlendFunction', w, GL_ONE, GL_ZERO, [0 0 0 1]);
            Screen('DrawTexture', w, masktex, [], [], [], [], [], [1 0 0 0], minimorphshader);
        else
            % alpha/mask인 masktex 자체를 시각화해 개념을 설명합니다.
            % alpha 값 1은 흰색, 0은 검은색, 중간 값은 회색으로 표시됩니다:
            Screen('BlendFunction', w, GL_ONE, GL_ZERO, [1 1 1 1]);
            Screen('DrawTexture', w, masktex, [], [], [], [], [], [1 0 0 0], minimorphshader);
        end

        % 2단계: 첫 번째 이미지를 그립니다. backbuffer의 alpha 값이 1.0이거나
        % 그에 가까운 곳에만(또는 점점 더 많이) 그려지고, 중심와 영역(alpha 값이
        % 낮거나 0인 곳)은 그대로 둡니다. 이는 backbuffer의 해당 alpha 값
        % (GL_DST_ALPHA)으로 각 픽셀의 색상 값을 가중해 구현합니다. [1 1 1 0]으로
        % alpha 채널 쓰기를 막아 alpha mask는 건드리지 않고 RGB 색상 채널만
        % 바꿉니다:
        if mode == 1 || mode == 3
            Screen('BlendFunction', w, GL_DST_ALPHA, GL_ZERO, [1 1 1 0]);
            Screen('DrawTexture', w, firstImage);
        end

        % 3단계: 두 번째 이미지를 그리되, backbuffer의 alpha 값이 0이거나 낮은
        % 곳에만(또는 점점 더 많이) 그립니다. 이는 backbuffer의 해당 alpha 값에
        % 1을 뺀 값(GL_ONE_MINUS_DST_ALPHA)으로 각 색상 값을 가중해 구현합니다.
        if mode == 2 || mode == 3
            Screen('BlendFunction', w, GL_ONE_MINUS_DST_ALPHA, GL_ONE, [1 1 1 0]);
            Screen('DrawTexture', w, secondImage);
        end

        % 여러 단계를 설명하는 text를 그립니다:
        switch(mode)
            case 0,
                txt = 'Step3: Draw into alpha mask texture around mouse position:\nThis shows the alpha mask texture used for mixing of the images (white = 1.0 alpha weight, black = 0.0 alpha weight)';
            case 1,
                txt = 'Step4: Draw first texture, but weight each incoming source color pixel by the alpha value stored in the framebuffers alpha channel';
            case 2,
                txt = 'Step5: Draw second texture, but weight each incoming source color pixel by 1 minus the alpha value stored in the framebuffers alpha channel';
            case 3,
                txt = 'Perform alpha weighted compositing (all previous steps together):\n1. Draw alpha weight mask according to mouse position,\n2. Overdraw with alpha-weighted first texture,\n3. Overdraw with 1-alpha weighted second texture.';
        end
        txt = [txt '\nPress the SPACE key to continue to next step.\nPress Cursor left key to switch drawing tool.\nPress ESCAPE to exit demo.\n'];
        txt = [txt 'Press left mouse button to draw mask, other mouse button to erase mask'];
        DrawFormattedText(w, txt, 0, 40, [1 0 0], 60);

        % 최종 결과를 화면에 표시합니다. 'Flip'은 그리기 surface도 검은
        % 배경색과 alpha 값 0으로 되돌립니다:
        Screen('Flip', w);
    end

    % 재미로 마지막으로 전체 이미지를 한 번 더 표시합니다...
    Screen('BlendFunction', w, GL_ONE, GL_ZERO);
    Screen('DrawTexture', w, secondImage);
    Screen('Flip', w);

    sca;
    fprintf('End of ImageMixingTutorial. Bye!\n\n');
    return;
catch
    % 이 "catch" 블록은 위 "try" 블록에서 오류가 났을 때 실행됩니다.
    % 중요한 점은 온스크린 창이 열려 있으면 닫는다는 것입니다.
    sca;
    ShowCursor;
    Priority(0);
    psychrethrow(psychlasterror);
end %try..catch..
