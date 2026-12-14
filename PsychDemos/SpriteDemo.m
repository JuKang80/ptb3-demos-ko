function SpriteDemo
%
% SpriteDemo
%
% 화면 위로 스프라이트를 움직이는 애니메이션을 보여줍니다. 이미지는
% 마우스를 따라다니며, 아주 큰 커서처럼 동작합니다.
%
% 애니메이션을 만드는 방법은 여러 가지입니다. 가장 단순한 방법은
% MovieDemo처럼 모든 프레임을 미리 계산해 영화를 보여주는 것입니다.
% 비교적 작은 물체가 예측할 수 없게 움직이는 모습을 보여주고 싶다면
% 스프라이트가 더 나은 방법일 수 있습니다. 여기서는 스프라이트 이미지를
% 담은 offscreen window 하나를 만들고, Screen 'CopyWindow'의 destination
% rect 인자로 화면 위치를 지정해 애니메이션의 각 프레임마다 그 이미지를
% 화면에 복사합니다.
%
% 참고: MovieDemo.
%
% tj <thomasjerde@hotmail.com> 님이 방법을 물어봐 주셔서 감사합니다.
% web http://groups.yahoo.com/group/psychtoolbox/message/1101 ;
%
% 6/20/02 awi  Wrote it as TargetDemo.  
% 6/20/02 dgp  Cosmetic.  Renamed SpriteDemo.
% 8/25/06 rhh  Added noise to the sprite.  Expanded comments.
% 10/14/06 dhb Save and restore altered prefs, more extensive comments for them
% 09/20/09 mk  Improve screenNumber selection as per suggestion of Peter April.

% ------ 파라미터 ------
spriteSize = 100; % 스프라이트의 높이와 너비(픽셀 단위, 스프라이트는 정사각형)
numberOfSpriteFrames = 25; % 스프라이트 애니메이션의 프레임 개수

try

    % ------ 화면 및 색상 설정 ------

    % 화면을 선택합니다.
    screenNumber = max(Screen('Screens'));

    % 색상을 가져옵니다.
    backgroundColor = BlackIndex(screenNumber);
    foregroundColor = WhiteIndex(screenNumber);
    foregroundMinusBackground = abs(foregroundColor - backgroundColor);

    % Screen은 창을 열 때 많은 설정과 성능 검사를 수행하며, 그 과정에서
    % 자세한 정보를 꽤 많이 출력합니다. 아래 명령은 이런 검사 동작을
    % 억제하고 데모가 바로 실행되도록 합니다. 자세한 검사를 하는 방법은
    % ScreenTest 예제를 참고하십시오.
    oldVisualDebugLevel = Screen('Preference', 'VisualDebugLevel', 3);
    oldSupressAllWarnings = Screen('Preference', 'SuppressAllWarnings', 1);

    % 창을 열고 배경을 흰색으로 칠합니다.
    window = Screen('OpenWindow', screenNumber, foregroundColor);

    % 마우스 커서를 숨깁니다.
    HideCursor;

    % ------ 애니메이션 설정 ------
    for i = 1 : numberOfSpriteFrames
        % 애니메이션 스프라이트의 프레임을 만듭니다. 여기서는
        % 애니메이션이 노이즈로 이루어집니다.
        spriteFrame(i) = Screen('MakeTexture', window, backgroundColor + foregroundMinusBackground * rand(spriteSize));
    end

    % ------ 상태 기록용 변수 ------

    spriteRect = [0 0 spriteSize spriteSize]; % 애니메이션 스프라이트의 경계 상자
    spriteFrameIndex = 1; % 애니메이션의 몇 번째 프레임을 보여줄까요?
    buttons = 0; % 사용자가 마우스를 클릭하면 'buttons'가 0이 아니게 됩니다.
    mX = 0; % 마우스 커서의 x 좌표
    mY = 0; % 마우스 커서의 y 좌표

    % 사용자가 마우스 버튼을 누르는 즉시 데모를 종료합니다.
    while ~any(buttons)
        % 다음 번 Screen('Flip')을 호출하면 사라지므로, 텍스트를 매번
        % 다시 그려야 합니다.
        Screen('DrawText', window, 'Move the mouse.  Click to exit', 0, 0, backgroundColor);

        % 마우스의 위치와 클릭 상태를 가져옵니다.
        previousX = mX;
        previousY = mY;
        [mX, mY, buttons] = GetMouse; 

        % 스프라이트를 새 위치에 그립니다.
        Screen('DrawTexture', window, spriteFrame(spriteFrameIndex), spriteRect, CenterRectOnPoint(spriteRect, mX, mY));
        % Screen('Flip')을 호출해 화면을 갱신합니다. 스프라이트를 지우고
        % 다시 그린 뒤에 'Flip'을 호출하면 스프라이트가 깜빡이지 않습니다.
        Screen('Flip', window);

        % 마우스가 움직일 때만 스프라이트를 애니메이션합니다.
        if (previousX ~= mX) || (previousY ~= mY)
            spriteFrameIndex = spriteFrameIndex + 1;
            if spriteFrameIndex > numberOfSpriteFrames
                spriteFrameIndex = 1;
            end
        end
    end

    % 마우스 커서를 다시 표시합니다.
    ShowCursor; 

    % 화면을 닫습니다.
    sca;

    % Preference를 복원합니다.
    Screen('Preference', 'VisualDebugLevel', oldVisualDebugLevel);
    Screen('Preference', 'SuppressAllWarnings', oldSupressAllWarnings);

catch
    % try 블록에서 오류가 발생하면, 사용자가 익숙한 MATLAB 프롬프트로
    % 돌아오게 합니다.
    ShowCursor; 
    sca;
    Screen('Preference', 'VisualDebugLevel', oldVisualDebugLevel);
    Screen('Preference', 'SuppressAllWarnings', oldSupressAllWarnings);
    psychrethrow(psychlasterror);
end
