function KbDemo
%% KbDemo
% 사용자가 키를 눌렀을 때 이를 감지하는 방법을 보여 줍니다.
% KbCheck, KbName, KbWait, GetChar, CharAvail을 참고하세요.
%
% KbXXX 함수들은 저수준 함수로 키보드의 상태를 직접 조회합니다.
% GetChar/CharAvail 인터페이스는 이벤트 큐에서 문자를 꺼내 옵니다.
% KbXXX 함수의 장점은 촘촘한 루프에서 문자를 기다릴 수 있다면
% 지연이 더 적다는 것입니다. 하지만 코드가 키보드 상태를 확인하는
% 사이에 키가 눌렸다 떼어지면 그 입력을 놓치게 됩니다.
% 
% GetChar/CharAvail의 장점은 비동기적으로 사용할 수 있다는 점입니다.
% 문자가 입력될 때 코드가 그것을 확인하고 있지 않아도 OS가 문자를
% 받아 둡니다.
%
% 이 데모는 Keyspan Digital Media Remote에서 잘 동작합니다:
% http://www.keyspan.com/products/usb/remote/
% 하지만 Digital Media Remote는 반응이 느린 편입니다(최대 교대 키 입력률 2 Hz).
% 따라서 반응 시간을 측정하기에는 적합하지 않을 수 있습니다.
%
% 보통은 입력한 문자가 명령 창이나 편집 중인 파일 중 포커스를 가진
% 쪽에 그대로 나타납니다. 스크립트 시작 부분에서 ListenChar(2);를 호출하고
% 스크립트 끝에서 ListenChar(0);을 호출하면 Matlab이 입력된 문자를 받지
% 않게 할 수 있습니다. 주의: 정상 종료 시와 모든 오류 처리 루틴에서 항상
% ListenChar(0)를 호출해야 합니다. 그렇지 않으면 Matlab의 키보드가 먹통이
% 되어 Matlab 창에 어떤 명령도 입력할 수 없게 됩니다! 이런 경우
% CTRL+C를 누르면 키보드가 다시 활성화됩니다.

% David Brainard, January, 1997
% Allen Ingling, February, 1998

% 01/22/97  dhb Wrote demos 2 & 3, as KeyTimingDemo.
% 03/06/97  dhb Change from TIMER to modern routines.
% 03/08/97  dgp Polished the instructions.
% 08/02/97  dgp Call FlushEvents('keyDown') after getting each
%               key press, to start fresh each time.
%               Explain difference between key presses and characters.
% 01/28/98  dgp Explain effect of CapsLock key.
% 02/28/98  dgp Mention new capability of KbCheck.
% 02/18/98  awi Wrote demos 1 & 4.
% 02/19/98  dgp Folded in awi's KbExplore.
% 02/28/98  dgp Folded in dhb's KeyTimingDemo.
% 03/02/98  dgp Cosmetic.
% 03/09/98  dhb Change case of screen to Screen.
%               Force 8-bit depth. DefaultClut.
% 03/10/98  dgp Allow all depths. Use new WhiteIndex and BlackIndex.
% 03/12/98  dgp Make sure Backgrounding is off.
% 03/19/99  dgp Use KbName. We no longer use GetChar, so Backgrounding no longer matters.
% 06/06/00  dgp Use arrow and escape keys instead of a, s and q to allow use with
%               the Keyspan Digital Media Remote, which has no letter keys.
%               http://www.keyspan.com/products/usb/remote/
% 02/11/01  awi Added platform conditionals for font names.
%               Conditionally call flushevents only on OS9. 
% 04/03/02  awi Restored flushevents under Windows
% 04/13/02  dgp Use Arial, eliminate conditionals.
% 09/23/06  rhh Ported part four of the demo to Mac OS X.
% 10/11/06  dhb Imported subfunctions into single file, use cell syntax.
% 10/11/06  dhb Added comment comparing to GetChar/CharAvail.
% 10/16/06  mk  Add call 'UnifyKeyNames' -> Same keynames on all systems.
% 10/17/06  mk  Remove calls to FlushEvents. They are meaningless for KbWait and KbCheck,
%               would only affect CharAvail and GetChar.
% 06/11/16  mk  Make sure to not crash on multiple key press.

% 모든 운영 체제에서 KbName이 동일한 키 이름을 받아들이도록 통합 모드를
% 활성화합니다:
KbName('UnifyKeyNames');

if IsWayland
    % Wayland에서 키 입력을 수집하려면 onscreen window가 필요합니다:
    w = Screen('OpenWindow', 0, [255 255 0], [0 0 300 300]);
    DrawFormattedText(w, 'Type in this window', 'center', 'center', [0 0 255]);
    Screen('Flip', w);
end

%% 4개의 데모를 차례로 실행합니다
% <shift>, <control>, <caps lock>, <option> 같은 보조 키를 포함해
% 눌린 키의 키보드 키 번호를 보고합니다. 보고되지 않는 유일한 키는
% 컴퓨터를 켜는 시작 키입니다.
KbDemoPart1;
WaitSecs(0.5);

% KbCheck를 사용해 키를 누른 시각을 보고합니다.
KbDemoPart2;
WaitSecs(0.5);

% KbWait를 사용해 키를 누른 시각을 보고합니다.
KbDemoPart3;
WaitSecs(0.5);

% 키를 실시간 컨트롤로 사용해 동적인 화면을 제어합니다.
KbDemoPart4;
return

%% Part 1
function KbDemoPart1
% 사용자가 키를 누르면 키 번호를 표시합니다.

fprintf('1 of 4.  Testing KbCheck and KbName: press a key to see its number.\n');
fprintf('Press the escape key to proceed to the next demo.\n');
escapeKey = KbName('ESCAPE');
while KbCheck; end % 모든 키가 눌림 해제될 때까지 기다립니다.

while 1
    % 키보드 상태를 확인합니다.
    [ keyIsDown, seconds, keyCode ] = KbCheck;
    keyCode = find(keyCode, 1);

    % 키를 누르고 있으면 키 코드 번호와 이름을 표시합니다.
    if keyIsDown
        % keyCode는 배열이므로 find(keyCode)를 사용합니다.
        % 'help KbCheck'를 참고하세요.
        fprintf('You pressed key %i which is %s\n', keyCode, KbName(keyCode));

        if keyCode == escapeKey
            break;
        end

        % 키를 계속 누르고 있으면 KbCheck는 여러 이벤트를 보고합니다.
        % 여러 'keyDown' 이벤트를 하나의 이벤트로 합치려면 모든 키가
        % 눌림 해제될 때까지 기다립니다.
        KbReleaseWait;
    end
end

return

%% Part 2
function KbDemoPart2
% 사용자가 키를 누를 때까지 경과한 시간(초)을 표시합니다.
fprintf('\n2 of 4. Testing KbCheck timing: please type a few keys.  (Try shift keys too.)\n');
fprintf('Type the escape key to proceed to the next demo.\n');
escapeKey = KbName('ESCAPE');
startSecs = GetSecs;

while 1
    [ keyIsDown, timeSecs, keyCode ] = KbCheck;
    keyCode = find(keyCode, 1);

    if keyIsDown
        fprintf('"%s" typed at time %.3f seconds\n', KbName(keyCode), timeSecs - startSecs);
        if keyCode == escapeKey
            break;
        end

        % 키를 계속 누르고 있으면 KbCheck는 여러 이벤트를 보고합니다.
        % 여러 'keyDown' 이벤트를 하나의 이벤트로 합치려면 모든 키가
        % 눌림 해제될 때까지 기다립니다.
        KbReleaseWait;
    end
end

return

%% Part 3
function KbDemoPart3
% KbWait로 키를 기다립니다.
fprintf('\n3 of 4.  Testing KbWait: hit any key.  Just once.\n');
startSecs = GetSecs;
timeSecs = KbWait;
[ keyIsDown, t, keyCode ] = KbCheck;
keyCode = find(keyCode, 1);

fprintf('"%s" typed at time %.3f seconds\n', KbName(keyCode), timeSecs - startSecs);

return

%% Part 4
function KbDemoPart4
% 키보드로 화면 위의 점을 제어합니다.

% 이 데모에서 사용할 매개변수입니다.
spotRadius = 25; % 점의 반지름.
rotationRadius = 200; % 회전 궤도의 반지름.
initialRotationAngle = 3 * pi / 2; % 초기 회전 각도(라디안).

try
    % 파란 화면 깜빡임을 없애고 불필요한 경고를 최소화합니다.
    Screen('Preference', 'VisualDebugLevel', 3);
    Screen('Preference', 'SuppressAllWarnings', 1);

    % 화면이 몇 개인지 확인하고 가장 큰 화면 번호를 사용합니다.
    whichScreen = max(Screen('Screens'));

    % 새 창을 엽니다.
    [ window, windowRect ] = Screen('OpenWindow', whichScreen);

    % 텍스트 표시 옵션을 설정합니다. Linux에서는 건너뜁니다.
    if ~IsLinux
        Screen('TextFont', window, 'Arial');
        Screen('TextSize', window, 18);
    end

    % 색을 설정합니다.
    black = BlackIndex(window);

    % 키를 설정합니다.
    rightKey = KbName('RightArrow');
    leftKey = KbName('LeftArrow');
    escapeKey = KbName('ESCAPE');

    % 매개변수를 적용합니다.
    spotDiameter = spotRadius * 2;
    spotRect = [0 0 spotDiameter spotDiameter];
    centeredspotRect = CenterRect(spotRect, windowRect); % 점을 화면 중앙에 둡니다.
    rotationAngle = initialRotationAngle;

    % 타이머를 설정합니다.
    startTime = now;
    durationInSeconds = 60 * 2;
    numberOfSecondsRemaining = durationInSeconds;

    % 남은 시간이 있는 동안 반복합니다.
    while numberOfSecondsRemaining > 0
        numberOfSecondsElapsed = round((now - startTime) * 10 ^ 5);
        numberOfSecondsRemaining = durationInSeconds - numberOfSecondsElapsed;

        Screen('DrawText', window, '4 of 4.  Press the left or right arrow key to move, or the escape key to quit.', 20, 20, black);
        Screen('DrawText', window, sprintf('%i seconds remaining...', numberOfSecondsRemaining), 20, 50, black);

        xOffset = rotationRadius * cos(rotationAngle);
        yOffset = rotationRadius * sin(rotationAngle);
        offsetCenteredspotRect = OffsetRect(centeredspotRect, xOffset, yOffset);
        Screen('FillOval', window, [0 0 127], offsetCenteredspotRect);
        Screen('Flip', window);

        [ keyIsDown, seconds, keyCode ] = KbCheck;

        if keyIsDown
            if keyCode(rightKey)
                if rotationAngle < 2 * pi
                    rotationAngle = rotationAngle + 0.1;
                else
                    rotationAngle = 0;
                end
            elseif keyCode(leftKey)
                if rotationAngle > 0
                    rotationAngle = rotationAngle - 0.1;
                else
                    rotationAngle = 2 * pi;
                end
            elseif keyCode(escapeKey)
                break;
            end
        end
    end

    sca;

    fprintf('\n4 of 4.  Done.\n');

catch
    sca;
    psychrethrow(psychlasterror);
end
return
