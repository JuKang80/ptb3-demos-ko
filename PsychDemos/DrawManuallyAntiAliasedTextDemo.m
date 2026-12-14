function DrawManuallyAntiAliasedTextDemo(ts)
% DrawManuallyAntiAliasedTextDemo([textSize=96]) - 특수한 용도로 텍스트를
% 수동으로 anti-alias 하는 방법을 보여줍니다.
%
% 어떤 이유로든 운영체제의 기본 텍스트 anti-aliasing을 사용할 수 없을 때
% 어느 정도 anti-alias된 텍스트를 효율적으로 그리는 방법을 보여주는
% 데모입니다.
%
% 먼저 텍스트를 아주 크게 offscreen window에 anti-aliasing 없이 그립니다.
% 그다음 이 offscreen window를 onscreen window에 alpha-blending과 bilinear
% texture filtering을 적용해 50% 크기로 줄여 그립니다. 이때 GLSL shader
% 기반 gaussian blur 연산을 함께 적용해 텍스트 윤곽의 고주파 성분 때문에
% 생기는 aliasing을 줄입니다.
%
% 이 방법은 최신 그래픽 카드가 필요하며 운영체제의 anti-aliasing만큼
% 효율적이지는 않지만, 제대로만 쓰면 충분히 빠릅니다.
%
% 참고: PsychDemos

% 3/8/04    awi     Wrote it.
% 7/13/04   awi     Added comments section.  
% 9/8/04    awi     Added Try/Catch, cosmetic changes to documentation.
% 1/21/05   awi     Replaced call to GetChar with call to KbWait. 
% 10/6/05   awi	    Note here cosmetic changes by dgp between 1/21/05 and 10/6/05	.
% 08/24/09  mk      Derived from DrawSomeTextDemo.

AssertOpenGL;

% 아주 큰 텍스트에 사용할 기본 텍스트 크기를 정합니다:
if nargin < 1
    ts = 96;
end

if IsOctave
  pkg load image;
end

try
    % 운영체제의 자동 텍스트 anti-aliasing을 끕니다.
    % 단, Windows에서는 AMD OpenGL 드라이버 버그를 피하기 위해 예외로 합니다...
    oldSetting = Screen('Preference', 'TextAntiAliasing', double(IsWin));

    % AMD 버그 우회 중에도 Windows에서 anti-aliasing을 끈 것과
    % 같은 효과가 나도록 합니다:
    oldSetting2 = Screen('Preference', 'TextAlphaBlending', double(~IsWin));

    % 디스플레이 번호가 가장 큰 화면을 고르는 것은
    % 자극을 어디에 표시할지에 대한 가장 합리적인 추정입니다.
    screens=Screen('Screens');
    screenNumber=max(screens);
    
    % 회색(128) 배경색으로 double-buffered onscreen window를 엽니다.
    % 또한 빠른 offscreen window 지원을 위해 imaging pipeline을
    % 사용합니다. 일반 Screen('OpenWindow',...) 호출로도 동작하지만
    % 더 느립니다:
    PsychImaging('PrepareConfiguration');
    PsychImaging('AddTask', 'General', 'UseFastOffscreenWindows');
    w=PsychImaging('OpenWindow', screenNumber, 128);
    
    % alpha-blending이 필요합니다:
    Screen('Blendfunction', w, GL_SRC_ALPHA, GL_ONE_MINUS_SRC_ALPHA);
    
    % 너비 5, 표준편차 1.5인 gaussian blur용 convolution shader를
    % 만듭니다. fspecial() 함수를 쓰려면 image processing toolbox가
    % 필요하며, 또는 5 x 5 gaussian convolution kernel 행렬을 직접
    % 계산해 넣어도 됩니다:
    kernel = fspecial('gaussian', 5, 1.5);
    shader = EXPCreateStatic2DConvolutionShader(kernel, 4, 4, 0, 2);

    Screen('TextFont',w, 'Courier New');
    Screen('TextSize',w, ts);
    Screen('TextStyle', w, 1+2);
    
    % 텍스트 문자열의 경계 상자를 계산합니다:
    bbox = ScaleRect(ceil(Screen('TextBounds', w, 'Hello World!')), 1.1, 1.1);
    
    % 원하는 배경색과 일치하는 배경색을 갖고 alpha 값은 0인,
    % 충분한 크기의 offscreen window를 만듭니다:
    woff = Screen('OpenOffscreenwindow', w, [128 128 128 0], bbox);
    
    % w와 같은 텍스트 속성을 woff에도 설정합니다:
    Screen('TextFont',woff, 'Courier New');
    Screen('TextSize',woff, ts);
    Screen('TextStyle', woff, 1+2);
    
    % offscreen window에 텍스트를 그립니다:
    Screen('DrawText', woff, 'Hello World!', 0, 0, 255); %[0, 0, 255, 255]);
    
    % 텍스트가 들어 있는 offscreen window를 50% 크기로 줄여,
    % bilinear texture filtering과 alpha-blending을 켠 상태로 그립니다.
    % 그리는 동안 gaussian blur shader를 적용해 고주파를 제거하여
    % aliasing artifact를 줄입니다:
    Screen('DrawTexture', w, woff, [], OffsetRect(ScaleRect(bbox, 0.5, 0.5), 100, 100), [], [], [], [], shader);
    
    % 비교를 위해 gaussian blur 없이 똑같이 그립니다:
    Screen('DrawTexture', w, woff, [], OffsetRect(ScaleRect(bbox, 0.5, 0.5), 100, 220), [], [], [], [], 0);

    % 화면에 표시합니다:
    Screen('Flip',w);

    KbStrokeWait;
    
    % 끝났습니다.
    sca;
    
    % anti-aliasing 설정을 복원합니다:
    Screen('Preference', 'TextAntiAliasing', oldSetting);
    Screen('Preference', 'TextAlphaBlending', oldSetting2);

catch %#ok<CTCH>
    % 위의 "try" 블록에서 오류가 발생하면 이 "catch" 블록이 실행됩니다.
    % 무엇보다도, onscreen window가 열려 있으면 여기서 확실히 닫아 줍니다.
    sca;

    % anti-aliasing 설정을 복원합니다:
    Screen('Preference', 'TextAntiAliasing', oldSetting);
    Screen('Preference', 'TextAlphaBlending', oldSetting2); 

    psychrethrow(psychlasterror);
end
