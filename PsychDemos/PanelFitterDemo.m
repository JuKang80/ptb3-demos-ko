function PanelFitterDemo
% PanelFitterDemo - panelfitter의 사용법을 시연합니다.
%
% 이 데모는 PsychImaging()의 고수준 설정 코드를 사용해 Screen()의
% panelfitter 기능을 사용하는 방법을 보여줍니다.
%
% panelfitter를 사용하면 "회전된 프레임버퍼(rotated framebuffer)"를 구현할 수
% 있습니다. 이 프레임버퍼의 모양(픽셀 단위 너비와 높이)은 "자연스러운"
% 세로 방향(일반적으로 가로 방향)에서 90도 단위로 회전한 디스플레이 장치에
% 맞춰집니다. 예를 들어, 자연스러운 가로 방향(높이보다 너비가 넓은)이고
% 해상도가 1920 x 1080 픽셀인 평면 패널이 있다고 해봅시다. 이제 어떤 이유로든
% 패널을 90도 회전시켜 "세로(portrait)" 방향(너비보다 높이가 큰)으로 바꾸고
% 싶다고 합시다. 이렇게 회전된 디스플레이용 자극 이미지를 그리는 것은
% 불편합니다. 피험자에게 모든 것이 90도 기울어진 채로 보이기 때문입니다.
% 이때 panelfitter가 도움이 됩니다. 일반적인 모양에서 90도 회전된 프레임버퍼,
% 즉 자연스러운 1920 x 1080 픽셀 대신 1080 x 1920 픽셀 크기의 프레임버퍼를
% 제공해 주기 때문입니다. 그러면 프레임버퍼의 모양과 방향이 디스플레이 장치의
% 실제 모양과 방향에 맞춰지므로, 이런 프레임버퍼에 그리는 일이 다시 자연스럽고
% 쉬워집니다.
%
% 이러한 회전은 PsychImaging('AddTask', 'General', 'UseDisplayRotation', angle);
% 명령으로 panelfitter에 요청할 수 있습니다.
%
% 운영체제의 디스플레이 제어 GUI에 있는 "Rotate display" 버튼이나 설정을
% 그냥 쓰지 않는 이유는 무엇일까요? 운영체제와 그래픽 카드가 그런 디스플레이
% 회전을 구현하는 방식은 보통 시각 자극 제시 시점(onset) 타이밍과 자극 제시
% 타임스탬프 기록에 심각한 영향을 주기 때문입니다. 즉, 자극 제시 타이밍에 대한
% 제어권을 잃게 됩니다. panelfitter는 타이밍이 계속 제어 가능하도록 보장합니다.
%
% panelfitter의 또 다른 용도는 평면 패널이나 비디오 프로젝터를 기본(native)
% 해상도와 다른 해상도나 이미지 크기로 동작시키고 싶을 때입니다.
% 예전의 CRT 모니터는 기본 해상도가 없었고 다양한 해상도와 주사율로
% 기분 좋게 표시할 수 있었습니다. 반면 현대의 평면 패널과 프로젝터는 고정된
% 픽셀 그리드 때문에 최대 해상도인 단 하나의 기본 해상도만 가집니다.
% 이런 디스플레이를 다른 해상도로 설정하면, 그래픽 하드웨어나 디스플레이 장치가
% 디지털 이미지 처리를 통해 입력 비디오 신호를 설정된 해상도에서 장치의 기본
% 해상도로 확대·축소하고 크기를 조정합니다. 이 과정은 처리 지연으로 인한
% 지연(lag)과 시각 자극 제시 시점의 비결정적 타이밍 편차를 유발할 수 있습니다.
% 따라서 이런 비기본(non-native) 해상도는 피하고 디스플레이를 기본(최대)
% 해상도로 실행해야 합니다. 그래도 패널의 기본 해상도와 다른 크기로 자극
% 이미지를 표시하고 싶다면 panelfitter가 도움을 줄 수 있습니다. 원하는 크기의
% 프레임버퍼를 제공한 다음, 그 프레임버퍼 안의 자극 이미지를 패널의 실제
% 프레임버퍼 해상도에 맞게 확대·축소합니다. 즉, 내용물을 패널에 딱 맞추는
% 것이어서 "panelfitter"라는 이름이 붙었습니다.
% PsychImaging('AddTask', 'General', 'UsePanelFitter', fitSize, 'Centered');
% 명령을 사용해 프레임버퍼 크기('fitSize')와 이미지를 패널에 배치·확대하는
% 전략을 지정할 수 있습니다.
%
% 다시 말하지만 운영체제의 디스플레이 GUI에서도 다른 해상도와 맞춤(fitting)
% 모드를 선택할 수 있습니다. 그러나 현재 운영체제와 그래픽 카드가 비기본 해상도와
% 맞춤을 구현하는 방식은 디지털 필터링, 리샘플링, 블러링을 수반하기 때문에
% 자극 제시 시점 타이밍과 타임스탬프 기록, 또는 저수준 자극 속성에 심각한
% 영향을 줄 수 있습니다. panelfitter는 타이밍 아티팩트를 방지하고 다른 속성들을
% 더 잘 제어할 수 있게 해 줍니다.
%
% 단, panelfitter 사용도 완전히 공짜는 아니라는 점을 알아 두세요:
%
% a) 현재 디스플레이 회전과 이미지 확대는 함께 잘 동작하지 않습니다.
%    둘 중 하나만 쓰면 잘 동작하지만, 둘을 함께 쓰면 버그와 아티팩트가
%    나타날 수 있습니다. 이는 현재 고수준 설정 코드의 한계입니다.
%    확대와 회전을 동시에 해야 한다면 Screen('PanelFitter') 저수준 설정 명령을
%    직접 사용해 원하는 해결책을 얻을 수 있을 것입니다. 또는
%    PsychImaging.m의 고수준 설정 코드를 고치고 확장해도 됩니다.
%
% b) 멀티샘플 안티앨리어싱(multisample anti-aliasing)은 구형 그래픽
%    하드웨어나, 10.9 "Mavericks"를 포함한 그 이전 Apple OSX 버전에서는
%    디스플레이 회전과 함께 동작하지 않습니다. OpenGL 3.2 이상을
%    지원하면 Linux나 Windows의 최신 GPU에서는 동작하지만, OSX에서는
%    같은 GPU라도 동작하지 않습니다. 이는 Apple이 도입한 순전히 정치적인
%    제한 때문이며, OSX를 본래보다 덜 유용하게 만듭니다.
%
% c) 처리 과정 때문에 최신 그래픽 카드에서도 Screen('Flip') 한 번당
%    1밀리초 미만 수준의 작은 성능 영향이 있습니다.
%

% History:
% 29-Sep-2013 mk   Written.

% 통일된 키 매핑과 정규화된 색 범위를 설정합니다:
PsychDefaultSetup(2);

% 외부 화면이 있으면 그 화면에 표시합니다:
screenId = max(Screen('Screens'));

% 이 간단한 데모에서는 전체 속도를 높이기 위해 sync 테스트를 사용하지 않습니다:
oldsynctest = Screen('Preference','SkipSyncTests', 2);

try
    % 먼저 디스플레이 회전을 보여줍니다:
    
    % 맞춤 작업을 위한 imaging pipeline을 준비합니다:
    PsychImaging('PrepareConfiguration');
    
    % 세로(portrait) 모드용으로 프레임버퍼를 시계 방향으로 회전합니다:
    PsychImaging('AddTask', 'General', 'UseDisplayRotation', 90);
    
    % 50% 회색 배경으로 전체 화면 창을 엽니다:
    w = PsychImaging('OpenWindow', screenId, 0.5);
    
    % 뭔가 끄적입니다:
    Screen('FrameRect', w, [0, 1, 0], [], 5);
    Screen('FillOval', w, [1, 1, 0]);
    Screen('TextSize', w, 48);
    DrawFormattedText(w, '<--- Hello World! --->\nTilt me counter-clockwise.\nPress key to continue.', 'center', 'center', [0,0,1]);
    
    % 키를 누를 때까지 기다립니다:
    ShowUntilKey(w);

    % 창을 닫습니다:
    sca;
    
    % 맞춤 작업을 위한 imaging pipeline을 준비합니다:
    PsychImaging('PrepareConfiguration');
    
    % 세로(portrait) 모드용으로 프레임버퍼를 반시계 방향으로 회전합니다:
    PsychImaging('AddTask', 'General', 'UseDisplayRotation', -90);
    
    % 50% 회색 배경으로 전체 화면 창을 엽니다:
    w = PsychImaging('OpenWindow', screenId, 0.5);
    
    % 뭔가 끄적입니다:
    Screen('FrameRect', w, [0, 1, 0], [], 5);
    Screen('FillOval', w, [1, 1, 0]);
    Screen('TextSize', w, 48);
    DrawFormattedText(w, '<--- Hello World! --->\nTilt me clockwise.\nPress key to continue.', 'center', 'center', [0,0,1]);

    % 키를 누를 때까지 기다립니다:
    ShowUntilKey(w);
    
    % 창을 닫습니다:
    sca;
    
    % 맞춤 작업을 위한 imaging pipeline을 준비합니다:
    PsychImaging('PrepareConfiguration');
    
    % 거꾸로 된 가로(landscape) 모드용으로 프레임버퍼를 180도 회전합니다:
    PsychImaging('AddTask', 'General', 'UseDisplayRotation', 180);
    
    % 50% 회색 배경으로 전체 화면 창을 엽니다:
    w = PsychImaging('OpenWindow', screenId, 0.5);
    
    % 뭔가 끄적입니다:
    Screen('FrameRect', w, [0, 1, 0], [], 5);
    Screen('FillOval', w, [1, 1, 0]);
    Screen('TextSize', w, 48);
    DrawFormattedText(w, '<--- Hello World! --->\nYou spin me right round baby right round!\nPress key to continue.', 'center', 'center', [0,0,1]);

    % 키를 누를 때까지 기다립니다:
    ShowUntilKey(w);
    
    % 창을 닫습니다:
    sca;
    
    % 확대를 보여줍니다. 실제 화면 크기의 1/4 크기인 프레임버퍼를 정의합니다:
    fitSize = [RectWidth(Screen('Rect', screenId)), RectHeight(Screen('Rect', screenId))] * 0.25;
    
    % 맞춤 작업을 위한 imaging pipeline을 준비합니다:
    PsychImaging('PrepareConfiguration');
    
    % 작은 프레임버퍼를 큰 프레임버퍼 안에 가운데 정렬합니다:
    PsychImaging('AddTask', 'General', 'UsePanelFitter', fitSize, 'Centered');
    
    % 50% 회색 배경으로 전체 화면 창을 엽니다:
    w = PsychImaging('OpenWindow', screenId, 0.5);
    
    % 뭔가 끄적입니다:
    Screen('FrameRect', w, [0, 1, 0], [], 5);
    Screen('FillOval', w, [1, 1, 0]);
    Screen('TextSize', w, 24);
    DrawFormattedText(w, '<--- Hello World! --->\nI am feeling small but\ncentered today!\nPress key to continue.', 'center', 'center', [0,0,1]);

    % 키를 누를 때까지 기다립니다:
    ShowUntilKey(w);

    % 창을 닫습니다:
    sca;
    
    % 맞춤 작업을 위한 imaging pipeline을 준비합니다:
    PsychImaging('PrepareConfiguration');
    
    % 작은 프레임버퍼를 큰 프레임버퍼 안에 가운데 정렬합니다. 원본 프레임버퍼의
    % 가로세로 비율(aspect ratio)을 유지하면서 최대 크기까지 확대합니다:
    PsychImaging('AddTask', 'General', 'UsePanelFitter', fitSize, 'Aspect');
    
    % 50% 회색 배경으로 전체 화면 창을 엽니다:
    w = PsychImaging('OpenWindow', screenId, 0.5);
    
    % 뭔가 끄적입니다:
    Screen('FrameRect', w, [0, 1, 0], [], 5);
    Screen('FillOval', w, [1, 1, 0]);
    Screen('TextSize', w, 24);
    DrawFormattedText(w, '<--- Hello World! --->\nI am feeling big and blurry.\nA nice new aspect!\nPress key to continue.', 'center', 'center', [0,0,1]);

    % 키를 누를 때까지 기다립니다:
    ShowUntilKey(w);
    
    % 창을 닫습니다:
    sca;
    
    % 맞춤 작업을 위한 imaging pipeline을 준비합니다:
    PsychImaging('PrepareConfiguration');
    
    % 작은 프레임버퍼를 큰 프레임버퍼 안에 가운데 정렬합니다. 가로세로 비율을
    % 유지하지 않더라도 최대 크기까지 확대합니다:
    PsychImaging('AddTask', 'General', 'UsePanelFitter', fitSize, 'Full');
    
    % 50% 회색 배경으로 전체 화면 창을 엽니다:
    w = PsychImaging('OpenWindow', screenId, 0.5, [], [], [], [], 8);
    
    % 뭔가 끄적입니다:
    Screen('FrameRect', w, [0, 1, 0], [], 5);
    Screen('FillOval', w, [1, 1, 0]);
    Screen('TextSize', w, 24);
    DrawFormattedText(w, '<--- Hello World! --->\nI am feeling big and soft.\nThat''s the way i like it!\nPress key to continue.', 'center', 'center', [0,0,1]);

    % 키를 누를 때까지 기다립니다:
    ShowUntilKey(w);
    
    % 창을 닫습니다:
    sca;
    
    Screen('Preference','SkipSyncTests', oldsynctest);
    return;
    
catch %#ok<*CTCH>
    sca;
    Screen('Preference','SkipSyncTests', oldsynctest);
    psychrethrow(psychlasterror);
end

% 함수 끝.
end

function ShowUntilKey(w)
    KbReleaseWait;
    
    while ~KbCheck
        [x, y] = GetMouse(w);
        [xm, ym] = RemapMouse(w, 'AllViews', x, y);
        Screen('DrawDots', w, [xm ; ym], 5, [1, 0, 0], [], 1);
        Screen('Flip', w, [], 1);
    end
end
