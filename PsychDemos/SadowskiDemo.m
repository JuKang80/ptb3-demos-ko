function SadowskiDemo(imgName)
% SadowskiDemo([imgName]);
%
% 지정한 이미지 파일 'imgName'에서 Sadowski 착시(Sadowski illusion)를
% 시연합니다. 'imgName'을 생략하면 기본 이미지를 사용합니다.
%
% 데모는 먼저 색 적응(color adaptation) 이미지를 보여 줍니다. 화면 중앙의
% fixation cross(응시점 십자)를 바라보세요. 그다음 키를 누르면 데모가 흑백
% 전용 테스트 이미지를 보여 줍니다. 놀라지 마세요! 아무 키나 누르면 적응
% 단계가 반복되고, ESCape 키를 누르면 데모가 종료됩니다. 왼쪽 화살표 키를
% 누르면 휘도 이미지 대신 흰색 테스트 patch가 표시됩니다.
%

% History:
% 17.03.2010  mk  Written. Inspired by a demo shown by Stuart Anstis.

% 설치 확인:
AssertOpenGL;

KbName('UnifyKeyNames')
escape = KbName('ESCAPE');
left = KbName('LeftArrow');

% 이미지 파일 이름을 생략하면 기본 토끼 이미지를 지정합니다:
if nargin < 1
    imgName = [];
end

if isempty(imgName)
    imgName = [PsychtoolboxRoot 'PsychDemos/konijntjes1024x768.jpg'];
end

% 파일 시스템에서 이미지를 읽습니다:
img = imread(imgName);

% 조작을 단순화하기 위해 RGB 이미지를 HSV 색 공간으로 변환합니다:
hsv = rgb2hsv(img);

% 순수 휘도(luminance) 이미지를 만들기 위해 휘도 채널을 추출합니다:
luma = hsv(:,:,3) * 255;

% 보조 디스플레이에 검은 배경의 창을 엽니다:
screenid = max(Screen('Screens'));
[win, winrect] = Screen('OpenWindow', screenid, 0);
Screen('TextSize', win, 24);

HideCursor;

% 휘도 전용 Texture를 만듭니다:
lumatex = Screen('MakeTexture', win, luma);

% 0.5배 축소를 위한 목적지 사각형을 계산합니다:
rect = Screen('Rect', lumatex);
s1 = RectWidth(rect) / RectWidth(winrect);
s2 = RectHeight(rect) / RectHeight(winrect);
sf = min(1/s1, 1/s2) * 0.5;
rect = ScaleRect(rect, sf, sf);
dstRect = CenterRect(rect, winrect);

% "반대 색(anti-color)"을 만들기 위해 hue 값을 0.5(180도)만큼 회전시킵니다:
hsv(:,:,1) = mod(hsv(:,:,1) + 0.5, 1);

% MK: 채도(saturation)를 바꾸는 것은 효과가 크지 않으니 그대로 둡니다. hsv(:,:,2) = 1.0;

% 반대 색 이미지에는 휘도 정보가 없으므로 휘도를 최대값의 50%로 고정합니다:
hsv(:,:,3) = 0.5;

% HSV에서 RGB 공간으로 다시 변환합니다:
anticolors = hsv2rgb(hsv) * 255;

% 이 이미지로 Texture를 만듭니다:
antitex = Screen('MakeTexture', win, anticolors);

while 1
    % 반대 색 이미지를 중앙에 겹친 fixation cross와 함께 표시합니다:
    Screen('DrawTexture', win, antitex, [], dstRect);
    DrawFormattedText(win, '+', 'center', 'center', 0);
    Screen('Flip', win);

    % 키 입력을 기다립니다:
    [secs, keycode] = KbStrokeWait;
    if keycode(left)
        % 왼쪽 화살표: 중성 흰색을 그립니다:
        Screen('FillRect', win, 255, dstRect);
    else
        % 다른 키: 휘도 전용 이미지를 그립니다:
        Screen('DrawTexture', win, lumatex, [], dstRect);
        DrawFormattedText(win, '+', 'center', 'center', 0);
    end
    Screen('Flip', win);

    % 키 입력을 기다립니다:
    [secs, keycode] = KbStrokeWait;
    % ESCape 키를 누르면 종료합니다:
    if keycode(escape)
        break;
    end
end

% 완료. 창을 닫고 모든 리소스를 해제합니다:
ShowCursor;
sca;

return;
