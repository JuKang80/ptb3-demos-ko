function SimpleImageMixingDemo(morphType, showMaskOnly)
% SimpleImageMixingDemo([morphType=gaussian][, showMaskOnly=0])
%
% 이 데모는 셰이더를 사용해 두 이미지/텍스처를 비균일한 투명도 패턴
% (여기서는 가우시안과 왼쪽에서 오른쪽으로 증가하는 램프로 예시하지만,
% 사실상 어떤 투명도 마스크든 사용할 수 있습니다)을 이용해 서로
% 변형(morph)하는 간단한 예를 보여줍니다.
%
% 입력 인자:
% morphType - 'gaussian' 또는 'ramp' 중 하나를 지정하는 문자열
% showMaskOnly - 마스크 자체를 볼지(1), 변형 결과를 볼지(0)를 정하는 0/1 값
%
% Made after ImageMixingTutorial.m by Mario Kleiner
% Written by Natalia Zaretskaya 25 Nov 2014

% 데모용 이미지가 있는 기본 경로:
basepath = [ PsychtoolboxRoot 'PsychDemos' filesep ];
imageFile = [basepath 'konijntjes1024x768blur.jpg'];

% 0에서 1 사이의 정규화된 색상 범위를 사용합니다
PsychDefaultSetup(2);

if nargin < 1 || isempty(morphType)
    % 램프(ramp)를 쓸지 가우시안(gaussian)을 쓸지 결정합니다
    morphType = 'gaussian'; % 'ramp' 또는 'gaussian'
end

if nargin < 2 || isempty(showMaskOnly)
    showMaskOnly = 0;
end

% 창을 엽니다
[w, wrect] = PsychImaging('OpenWindow',  max(Screen('Screens')), [0.5 0.5 0.5], []);
[cx, xy] = RectCenter(wrect);
Screen('TextSize', w, 20)


% 온스크린 창과 같은 크기의 오프스크린 창을 엽니다. 이 창은 나중에 두
% 이미지를 섞을 때 사용할 alpha/혼합 가중치 채널을 정의하는 데 씁니다:
masktex = Screen('OpenOffscreenWindow', w, [0 0 0 0]);


% -- 텍스처 만들기 -- %
mat1 = imread(imageFile); % 귀여운 토끼 이미지
mat2 = rand(size(mat1)); % 무작위 노이즈

tex1 = Screen('MakeTexture', w, mat1);
tex2 = Screen('MakeTexture', w, mat2); % 상하가 뒤집힘


% 텍스처의 최대 네 입력 채널을 가중치가 적용된 선형 조합으로 결합할 수 있는
% 셰이더를 만듭니다. 가중치는 'DrawTexture'의 modulateColor 파라미터로
% 지정합니다. morphedAlphaTexture에 저장된 최대 네 개의 alpha 마스크 사이를
% 변형(morph)하는 데 사용됩니다.
minimorphshader = CreateSinglePassImageProcessingShader(w, 'WeightedColorComponentSum');

% 변형할 alpha 패턴을 담은 텍스처를 만듭니다.
if strcmp(morphType, 'ramp')
    morphPattern = meshgrid(0:RectWidth(wrect./2), 0:RectHeight(wrect./2));
    morphPattern = morphPattern./max(morphPattern(:));
    disp('using ramp!')
elseif strcmp(morphType, 'gaussian')
    xsd = 130; % 표준 편차
    ysd = 130;
    x = -RectHeight(wrect./2)/2:RectHeight(wrect./2)/2;
    y = -RectHeight(wrect./2)/2:RectHeight(wrect./2)/2;
    [x,y] = meshgrid(x,y);
    morphPattern = exp( -((x / xsd).^2) - ((y / ysd).^2) ); % 가우시안
    disp('using gaussian!')
else
    sca
    error('Undefined morph pattern');
end
morphTex = Screen('MakeTexture', w, morphPattern, [], [], [], [], minimorphshader);



c = 1;
while 1
    
    % 키보드 입력을 확인합니다:
    keyIsDown = KbCheck;
    if keyIsDown
        break
    end
    
    % 단순화를 위해 사인(sine) 변조를 사용합니다
    % morph 값은 0(이미지 A)에서 2(이미지 B)까지 변하며
    % 1은 중간 단계에 해당합니다
    morphValue = (sin(0.01*c)+1);
    
    % 마스크가 모두 0에서 가우시안 덩어리(blob)를 거쳐 모두 1이 되었다가 다시 되돌아옵니다:
    if morphValue < 1
        weights = [morphValue, 0, 0, 0];
    else
        eweight = morphValue - 1;
        weights = [1 - eweight, 0, 0, eweight];
    end
    Screen('DrawTexture', masktex, morphTex, [], CenterRectOnPoint(wrect./1.5, cx, xy), [], [], [], weights);
    
    % 먼저 alpha blending(== GL_ONE, GL_ZERO)을 사용하지 않고
    % 프레임버퍼를 backgroundcolor로 지웁니다. 채널 마스크를 [1 1 1 1]로
    % 설정해 모든 채널에 쓰기를 허용하므로, 모든 것이 올바른 시작값으로
    % 깨끗하게 지워집니다:
    Screen('BlendFunction', w, GL_ONE, GL_ZERO, [0 0 0 1]);
    Screen('FillRect', w, [0.5 0.5 0.5]);
    
    % 그다음 alpha blending을 끈 상태로 마스크 텍스처를 그립니다.
    % 이때 *오직* alpha 채널에만 그립니다. RGB 색상 채널은 건드리지 않고,
    % 채널 마스크 [R G B A] = [0 0 0 1]을 사용해 alpha 채널에만
    % 그리기를 허용합니다. modulateColor = [1 0 0 0]과
    % minimorphshader를 사용하면 빨간 채널이 alpha 채널로 복사됩니다.
    % 빨간 채널 == 휘도(luminance)이므로, masktext의 회색조 휘도 값이
    % 최종 마스크 가중치를 직접 정의한다는 뜻입니다.
    
    if showMaskOnly
        Screen('BlendFunction', w, GL_ONE, GL_ZERO, [1 1 1 1]); % => 이미지를 그리지 않고 [1 1 1 1]을 사용해 마스크를 시각화합니다
        Screen('DrawTexture', w, masktex, [], [], [], [], [], [1 0 0 0], minimorphshader);
    else
        Screen('BlendFunction', w, GL_ONE, GL_ZERO, [0 0 0 1]); % => 이미지를 그리지 않고 [1 1 1 1]을 사용해 마스크를 시각화합니다
        Screen('DrawTexture', w, masktex, [], [], [], [], [], [1 0 0 0], minimorphshader);
        
        % 첫 번째 이미지를 그립니다
        Screen('BlendFunction', w, GL_DST_ALPHA, GL_ZERO, [1 1 1 0]);
        Screen('DrawTexture', w, tex1, [], CenterRectOnPoint(wrect./1.5, cx, xy));
        
        % 두 번째 이미지를 그립니다
        Screen('BlendFunction', w, GL_ONE_MINUS_DST_ALPHA, GL_ONE, [1 1 1 0]);
        Screen('DrawTexture', w, tex2, [], CenterRectOnPoint(wrect./1.5, cx, xy));
    end
    
    % 변형 단계를 값으로 표시합니다:
    myString = sprintf('morph stage 0 to 2: %1.1f ', morphValue);
    DrawFormattedText(w, myString, 0, 0, [1 0 0 ]);
    
    Screen('Flip', w);
    
    c = c+1; % 카운트를 갱신합니다
end

sca
end
