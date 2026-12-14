function DriftDemo6(angle, cyclespersecond, f)
% function DriftDemo6(angle, cyclespersecond, f)
% ___________________________________________________________________
%
% 이 데모는 Screen('DrawTexture')와 GLSL texture draw shader를 함께 사용해
% 두 개의 움직이는 격자(grating)를 효율적으로 합성하는 방법을 보여 줍니다.
%
% 이 데모는 원형 aperture를 통해 움직이는 사인 격자를 보여 줍니다. 움직이는
% 격자 주위는 서로 다른 방향의 두 번째 움직이는 격자를 보여 주는
% 고리(annulus)로 둘러싸여 있습니다.
%
% 데모는 키를 누르거나 60초가 지나면 끝납니다.
%
% 이 데모는 shading을 지원하는 최신 그래픽 하드웨어가 필요하며, 그렇지 않으면
% 중단됩니다.
%
% 이전 데모와 비교하면, 격자 Texture를 그릴 때 이미 격자가 그려진 뒤 두 번째
% pass에서 aperture를 적용하는 대신, 하나의 그리기 pass 안에서 격자
% Texture에 aperture를 바로 적용합니다. 이 방식은 dual-pass 방법보다 더
% 간단하고 빠릅니다. 이를 위해 격자 패턴은 하나의 Texture의 luminance
% 채널에, alpha-mask는 *같은 Texture*의 alpha 채널에 저장합니다. 그릴 때
% MakeTextureDrawShader()로 만든 특수 texture filter shader를 적용합니다. 이
% shader는 Texture의 luminance 또는 rgb 채널과 별개로 alpha 채널을 다룰 수
% 있게 해 줍니다. 즉, alpha 채널은 있는 그대로 적용하고 luminance 또는 rgb
% 채널에는 약간의 shift를 적용합니다.
%
% 이 절차를 두 번째 마스크된 Texture로 반복하여 서로 다른 두 개의 움직이는
% 격자를 만들어 겹쳐 표시합니다.
%
% 같은 효과는 이전 하드웨어에서 영리한 alpha blending으로도 얻을 수
% 있습니다(예: DriftDemo5 참고). 이 데모의 목적은 그리기 중에 Texture를 더
% 효율적으로 조작하는 GLSL shader 사용법을 보여 주는 것입니다.
%
% 매개변수:
%
% angle = 수직 방향을 기준으로 한 격자의 각도.
% cyclespersecond = 격자의 속도(초당 사이클 수).
% f = 격자의 주파수(픽셀당 사이클 수).
%
% _________________________________________________________________________
%
% see also: PsychDemos, MovieDemo

% HISTORY
% 3/31/09 mk Written.

if nargin < 3 || isempty(f)
    % 격자 주파수(픽셀당 사이클)
    f=0.05;
end;

if nargin < 2 || isempty(cyclespersecond)
    % 격자의 속도(초당 사이클 수):
    cyclespersecond=1;
end;

if nargin < 1 || isempty(angle)
    % 격자의 각도: 기본값은 30도입니다.
    angle=30;
end;

movieDurationSecs=60; % 60초 후 데모를 중단합니다.
texsize=300; % 격자 이미지 크기의 절반.

try
    AssertOpenGL;

    % 화면 목록을 가져와 가장 높은 화면 번호를 가진 화면을 고릅니다.
    screenNumber=max(Screen('Screens'));

    % 흰색과 검은색에 해당하는 색상 값을 찾습니다.
    white=WhiteIndex(screenNumber);
    black=BlackIndex(screenNumber);

    % 일부 그래픽 카드에서 반올림 오차가 생기지 않도록 회색 값을 정수로
    % 반올림합니다:
    gray=round((white+black)/2);

    % 이렇게 하면 부동소수점 framebuffer에서도 gray가 잘 정의됩니다.
    % 이 데모에서는 엄밀히 필요하지는 않습니다:
    if gray == white
      gray=white / 2;
    end
    inc=white-gray;

    % 회색 배경으로 이중 버퍼 전체 화면 창을 엽니다:
    w =Screen('OpenWindow',screenNumber, gray);

    % 이 GPU가 shading을 전혀 지원하지 않는지 확인합니다:
    AssertGLSL;
    
    % 마스크된 Texture를 그리는 일반적인 경우를 위해 alpha blending을
    % 활성화합니다:
    Screen('BlendFunction', w, GL_SRC_ALPHA, GL_ONE_MINUS_SRC_ALPHA);

    % 마스크된 Texture를 그리기 위한 특수 texture drawing shader를 만듭니다:
    glsl = MakeTextureDrawShader(w, 'SeparateAlphaChannel');

    % 격자의 매개변수를 계산합니다:
    p=ceil(1/f); % 픽셀/사이클, 올림 처리.
    fr=f*2*pi;
    visiblesize=2*texsize+1;

    % 정적인 격자 이미지 하나를 만듭니다:
    x = meshgrid(-texsize:texsize + p, -texsize:texsize);
    grating = gray + inc*cos(fr*x);

    % alpha 채널을 위한 원형 aperture를 만듭니다:
    [x,y]=meshgrid(-texsize:texsize, -texsize:texsize);
    circle = white * (x.^2 + y.^2 <= (texsize)^2);

    % 'grating'의 두 번째 채널(alpha 채널)을 'circle'에 정의된 aperture로
    % 설정합니다:
    grating(:,:,2) = 0;
    grating(1:2*texsize+1, 1:2*texsize+1, 2) = circle;

    % alpha로 마스크된 격자를 Texture에 저장하고 특수 'glsl' texture
    % shader를 연결합니다:
    gratingtex1 = Screen('MakeTexture', w, grating , [], [], [], [], glsl);

    % 두 번째 움직이는 격자 Texture를 만듭니다. 이번에는 texsize가 첫 번째
    % Texture의 절반입니다:
    texsize = ceil(texsize/2);
    visible2size = 2*texsize+1;
    x = meshgrid(-texsize:texsize + p, -texsize:texsize);
    grating = gray + inc*cos(fr*x);

    % alpha 채널을 위한 원형 aperture를 만듭니다:
    [x,y]=meshgrid(-texsize:texsize, -texsize:texsize);
    circle = white * (x.^2 + y.^2 <= (texsize)^2);

    % 'grating'의 두 번째 채널(alpha 채널)을 'circle'에 정의된 aperture로
    % 설정합니다:
    grating(:,:,2) = 0;
    grating(1:2*texsize+1, 1:2*texsize+1, 2) = circle;

    % alpha로 마스크된 격자를 Texture에 저장하고 특수 'glsl' texture
    % shader를 연결합니다:
    gratingtex2 = Screen('MakeTexture', w, grating, [], [], [], [], glsl);
    
    % 화면에 그릴 원본 사각형(srcRect)의 정의:
    srcRect=[0 0 visiblesize visiblesize];

    % 화면에 그릴 원본 사각형의 정의:
    src2Rect=[0 0 visible2size visible2size];

    % 모니터 refresh 간격의 길이를 조회합니다:
    ifi=Screen('GetFlipInterval', w);

    waitframes = 1;
    waitduration = waitframes * ifi;

    % 위의 ceil() 연산 없이 p를 다시 계산합니다.
    % 그렇지 않으면 반올림 때문에 drift 속도가 틀어집니다!
    p = 1/f; % 픽셀/사이클

    % 요청한 격자 속도(초당 사이클 수)를 주어진 waitduration을 가정해
    % "프레임당 픽셀 수"라는 shift 값으로 변환합니다:
    shiftperframe = cyclespersecond * p * waitduration;

    % VBL과 동기화하고 "WaitBlanking" 에뮬레이션을 위한 초기 VBL-Timestamp를
    % 얻기 위해 먼저 Flip을 실행합니다:
    vbl = Screen('Flip', w);

    % 사용자가 키를 눌러 중단하지 않으면 최대 'movieDurationSecs'초 동안
    % 실행합니다.
    vblendtime = vbl + movieDurationSecs;
    i=0;

    % 애니메이션 루프: 타임아웃 또는 키 입력까지 실행합니다.
    while (vbl < vblendtime) && ~KbCheck
        
        % 프레임마다 "shiftperframe"픽셀만큼 격자를 이동시킵니다. 픽셀
        % 오프셋 'yoffset'을 Screen('DrawTexture')의 매개변수로 전달합니다.
        % 연결된 'glsl' texture draw shader가 그리기 중에 Texture의 RGB 또는
        % Luminance 색상 채널에 이 'yoffset' 픽셀 이동을 적용하여 격자를
        % 움직입니다. 이동된 격자를 그리기 전에 Alpha 채널 안의 이동하지 않은
        % alpha mask 값으로 격자를 마스크합니다:
        yoffset = mod(i*shiftperframe,p);
        i=i+1;

        % "angle"만큼 회전한 첫 번째 격자 Texture를 그립니다:
        Screen('DrawTexture', w, gratingtex1, srcRect, [], angle, [], [], [], [], [], [0, yoffset, 0, 0]);

        % "angle+45"만큼 회전한 두 번째 격자 Texture를 그립니다:
        Screen('DrawTexture', w, gratingtex2, src2Rect, [], angle+45, [], [], [], [], [], [0, yoffset, 0, 0]);

        % 마지막으로 다시 그린 뒤 'waitframes' 모니터 refresh 간격 후에
        % Flip합니다.
        vbl = Screen('Flip', w, vbl + (waitframes - 0.5) * ifi);
    end;

    % 온스크린 창과 오프스크린 창을 닫는 같은 명령으로 Texture도 닫힙니다.
    sca;

catch
    % 이 "catch" 구역은 위의 "try" 구역에서 오류가 발생한 경우 실행됩니다.
    % 무엇보다 중요한 것은 열려 있는 온스크린 창을 닫아 주는 일입니다.
    sca;
    psychrethrow(psychlasterror);

end %try..catch..
