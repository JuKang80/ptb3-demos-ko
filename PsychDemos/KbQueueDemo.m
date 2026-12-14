function KbQueueDemo(deviceIndex)
%% KbQueueDemo([deviceIndex])
% 사용자가 키를 눌렀을 때 이를 감지하는 방법을 보여줍니다.
% KbQueueCheck, KbQueueWait, KbName, KbCheck, KbWait, GetChar, CharAvail 참고.
%
% KbQueueXXX 함수들은 KbCheck, KbWait처럼 저수준이지만, GetChar/CharAvail처럼
% 큐(queue)를 사용하므로 짧은 순간의 이벤트도 잡아낼 수 있습니다.
% 
% GetChar/CharAvail처럼 KbQueueXXX 함수들은 비동기적으로 사용할 수 있습니다.
% 큐가 이미 생성(KbQueueCreate)되고 시작(KbQueueStart)된 상태라면, 코드가 현재
% 입력을 확인하고 있지 않아도 운영체제가 키 입력을 받아 둡니다.
%
% GetChar/CharAvail과 달리 KbQueueXXX 함수들은 modifier key의 단독 누름도
% 감지할 수 있습니다. 또한 키 누름 시각은 GetChar/CharAvail이나 KbCheck보다
% 더 정확하며, 시간 기준(timebase)은 GetSecs가 반환하는 것과 동일합니다
% (GetChar/CharAvail과는 다릅니다).
%
% 여기서 앞의 네 데모는 KbDemo.m의 데모들과 대응됩니다.

% Roger Woods, November, 2007

% 11/03/07  rpw Wrote demos 1-5
% 05/21/12  mk  Add event buffer test to demo 5.
% 01/31/16  mk  Suppress keypress spilling via ListenChar(-1);
% 08/30/16  dcn Add exercising all options of KbQueueWait

if nargin < 1
  deviceIndex = [];
end

% 모든 운영체제에서 동일한 키 이름을 사용할 수 있도록 KbName의 unified mode를
% 활성화합니다:
KbName('UnifyKeyNames');

% 키 입력이 콘솔로 흘러들어가는 것을 막습니다:
ListenChar(-1);

%% 5개의 데모를 차례로 실행

try
  % <shift>, <control>, <caps lock>, <option> 같은 modifier key를 포함해
  % 눌린 키의 키 번호를 보고합니다. 보고되지 않는 유일한 키는 컴퓨터를 켜는
  % 시작 버튼입니다.
  KbQueueDemoPart1(deviceIndex);
  WaitSecs(0.5);

  % KbQueueCheck로 키 누름 시각을 보고합니다.
  KbQueueDemoPart2(deviceIndex);
  WaitSecs(0.5);

  % KbQueueWait로 키 누름 시각을 보고합니다.
  KbQueueDemoPart3(deviceIndex);
  WaitSecs(0.5);

  % 키를 동적 화면의 실시간 제어 입력으로 사용합니다.
  KbQueueDemoPart4(deviceIndex);

  % 다른 코드가 실행되는 동안 눌린 키를 식별합니다
  KbQueueDemoPart5(deviceIndex);
  WaitSecs(0.5);

  % KbQueueWait의 모든 옵션을 연습합니다
  KbQueueDemoPart6(deviceIndex);

  ListenChar(0);
catch
  ListenChar(0);
  psychrethrow(psychlasterror);
end

return

%% Part 1
function KbQueueDemoPart1(deviceIndex)
% 사용자가 키를 누르면 키 번호를 표시합니다.

fprintf('1 of 6.  Testing KbQueueCheck and KbName: press a key to see its number.\n');
fprintf('Press the escape key to proceed to the next demo.\n');
escapeKey = KbName('ESCAPE');
KbQueueCreate(deviceIndex);
while KbCheck; end % 모든 키가 놓일 때까지 기다립니다.

KbQueueStart(deviceIndex);

while 1
    % 큐에 키 누름이 있는지 확인합니다.
    [ pressed, firstPress]=KbQueueCheck(deviceIndex);

    % 사용자가 키를 눌렀다면 키 코드 번호와 이름을 표시합니다.
    if pressed

        % firstPress는 누르지 않은 키에 0, 누른 키에 0이 아닌 값이 들어 있는
        % 배열이므로 find(firstPress)를 사용합니다.
        %
        % 아래 fprintf 문은 한 번에 키가 하나만 눌렸다고 암묵적으로 가정합니다.
        % 이 가정이 맞지 않으면 에러가 발생합니다.

        fprintf('You pressed key %i which is %s\n', min(find(firstPress)), KbName(min(find(firstPress))));

        if firstPress(escapeKey)
            break;
        end
    end
end
KbQueueRelease(deviceIndex);
return

%% Part 2
function KbQueueDemoPart2(deviceIndex)
% 사용자가 키를 누르면 그때까지 경과한 시간(초)을 표시합니다.
fprintf('\n2 of 6. Testing KbQueueCheck timing: please type a few keys.  (Try shift keys too.)\n');
fprintf('Type the escape key to proceed to the next demo.\n');
escapeKey = KbName('ESCAPE');
startSecs = GetSecs;

KbQueueCreate(deviceIndex);
KbQueueStart(deviceIndex);

while 1
    [ pressed, firstPress]=KbQueueCheck(deviceIndex);
    timeSecs = firstPress(find(firstPress)); %#ok<FNDSB>
    if pressed
        % 여기서도 여러 키가 동시에 눌리면 fprintf에서 에러가 발생합니다
        fprintf('"%s" typed at time %.3f seconds\n', KbName(min(find(firstPress))), timeSecs - startSecs);
        
        if firstPress(escapeKey)
            break;
        end
	end
end
KbQueueRelease(deviceIndex);
return

%% Part 3
function KbQueueDemoPart3(deviceIndex)

% KbQueueWait로 "a" 키를 기다립니다.
keysOfInterest=zeros(1,256);
keysOfInterest(KbName('a'))=1;
KbQueueCreate(deviceIndex, keysOfInterest);
fprintf('\n3 of 6.  Testing KbQueueWait: waiting for a press of the "a" key; all others will be ignored\n');
startSecs = GetSecs;
KbQueueStart(deviceIndex);
timeSecs = KbQueueWait(deviceIndex);

fprintf('The "a" key was pressed at time %.3f seconds\n', timeSecs - startSecs);
KbQueueRelease(deviceIndex);
return

%% Part 4
function KbQueueDemoPart4(deviceIndex)
% 키보드로 화면 위의 점(spot)을 제어합니다.

% 이 데모에서 사용할 파라미터입니다.
spotRadius = 25; % 점(spot)의 반지름
rotationRadius = 200; % 회전 반지름
initialRotationAngle = 3 * pi / 2; % 초기 회전 각도 (라디안)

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

    % 색상을 설정합니다.
    black = BlackIndex(window);
    
    % 키를 설정합니다.
    rightKey = KbName('RightArrow');
    leftKey = KbName('LeftArrow');
    escapeKey = KbName('ESCAPE');
    
    keysOfInterest=zeros(1,256);
    keysOfInterest(rightKey)=1;
    keysOfInterest(leftKey)=1;
    keysOfInterest(escapeKey)=1;
    
    % 파라미터를 적용합니다.
    spotDiameter = spotRadius * 2;
    spotRect = [0 0 spotDiameter spotDiameter];
    centeredspotRect = CenterRect(spotRect, windowRect); % 점을 화면 중앙에 배치합니다.
    rotationAngle = initialRotationAngle;
    
    % 타이머를 설정합니다.
    startTime = now;
    durationInSeconds = 60 * 2;
    numberOfSecondsRemaining = durationInSeconds;
    
    KbQueueCreate(deviceIndex, keysOfInterest);
    KbQueueStart(deviceIndex);
    
    % 남은 시간이 있는 동안 반복합니다.
    while numberOfSecondsRemaining > 0
            numberOfSecondsElapsed = round((now - startTime) * 10 ^ 5);
            numberOfSecondsRemaining = durationInSeconds - numberOfSecondsElapsed;
        
            Screen('DrawText', window, '4 of 5.  Press the left or right arrow key to move, or the escape key to quit.', 20,  20, black);
            Screen('DrawText', window, sprintf('%i seconds remaining...', numberOfSecondsRemaining), 20, 50, black);
            
            xOffset = rotationRadius * cos(rotationAngle);
            yOffset = rotationRadius * sin(rotationAngle);
            offsetCenteredspotRect = OffsetRect(centeredspotRect, xOffset, yOffset);
            Screen('FillOval', window, [0 0 127], offsetCenteredspotRect);
            Screen('Flip', window);
            
            % 화살표 키를 누른 채로 유지해도 점이 계속 움직이지는 않습니다.
            % 왜냐하면 키 누름 이벤트가 한 번만 생성되기 때문입니다
            % (KbDemo.m의 비슷한 데모와 비교해 보십시오).
            %
            % 다음과 같은 호출로 키가 놓였는지 확인하면 이 문제를 우회할 수 있습니다:
            % [pressed, firstPress, firstRelease, lastPress, lastRelease]= KbQueueCheck(deviceIndex)
            % 관심 있는 키에 대해 lastRelease가 lastPress보다 더 최근인지 확인하고,
            % 이를 루프 반복 사이에 추적하면 됩니다. 하지만 키의 현재 상태를
            % 직접 반영하는 KbCheck를 사용하는 편이 더 쉽습니다 (KbDemo.m 참고).
            
            [ pressed, firstPress]=KbQueueCheck(deviceIndex);
           
            if pressed
                if firstPress(rightKey)
                    if rotationAngle < 2 * pi
                        rotationAngle = rotationAngle + 0.1;
                    else
                        rotationAngle = 0;
                    end
                elseif firstPress(leftKey)
                    if rotationAngle > 0
                        rotationAngle = rotationAngle - 0.1;
                    else
                        rotationAngle = 2 * pi;
                    end
                elseif firstPress(escapeKey)
                    break;
                end
            end
            
    end
    sca;
    KbQueueRelease(deviceIndex);  % catch 절에도 KbQueueRelease가 있다는 점에 주의하십시오
    fprintf('\n4 of 6.  Done.\n');    

catch
    KbQueueRelease(deviceIndex);
    sca;
    psychrethrow(psychlasterror);
end
return


%% Part 5
function KbQueueDemoPart5(deviceIndex)
% 다른 코드가 실행되는 동안 눌린 키 목록을 출력합니다

fprintf('5 of 6.  Testing KbQueueCheck asynchronously:\nPress one or more keys during the next 10 seconds.\n');
KbQueueCreate(deviceIndex);
KbQueueStart(deviceIndex);
WaitSecs(10);
fprintf('\n');
KbQueueStop(deviceIndex);	% 큐로 이벤트 전달을 중단합니다
fprintf('Keypresses during the next 5 seconds will be ignored\n\n');
WaitSecs(5);
[ pressed, firstPress]=KbQueueCheck(deviceIndex);
fprintf('You pressed the following keys during the interval when keypresses were being recorded:\n');
pressedKeys = KbName(firstPress) %#ok<NOPRT,NASGU>

fprintf('\n\nTesting KbEvent-Buffer. It should contain the same information.\n');
fprintf('During the test interval, %i events were recorded.\n', KbEventAvail(deviceIndex));
fprintf('Will print all of them:\n\n');
while KbEventAvail(deviceIndex)
    [evt, n] = KbEventGet(deviceIndex);
    fprintf('Event is:\n'); disp(evt);
    fprintf('\nNow %i events remaining.\n', n);
end

fprintf('Done. Flushing the buffer for fun...\n');
n = KbEventFlush(deviceIndex);
if n == 0
    fprintf('There were zero events remaining at flush time, as expected.\n');
else
    fprintf('Ohoh! There were %i events remaining, while i expected zero events?!?\n', n);
end
fprintf('KbEventBuffer test finished.\n\n');

KbQueueRelease(deviceIndex);
return


%% Part 6
function KbQueueDemoPart6(deviceIndex)
% KbQueueWait의 모든 옵션을 연습합니다

fprintf('6 of 6.  Testing KbQueueWait''s various wait modes.\n');
% 모든 키를 기다립니다
KbQueueCreate(deviceIndex);
KbQueueStart(deviceIndex);
startSecs = GetSecs;

% 키를 놓을 때까지(keyup) 기다립니다
fprintf('Soon we''ll wait for a key release. Press any key within the next 5 seconds\n');
WaitSecs(5);
fprintf('waiting for key release, release the key you pressed\n');
timeSecs = KbQueueWait(deviceIndex,1);
fprintf('key released at time %.3f seconds\n\n', timeSecs - startSecs);

% 키를 누를 때까지(keydown) 기다립니다
fprintf('Waiting for key press on the keyboard. Press and hold any key\n');
timeSecs = KbQueueWait(deviceIndex,0);
fprintf('key pressed at time %.3f seconds\n\n', timeSecs - startSecs);

% 모든 키가 놓인 후 키를 누를 때까지 기다립니다
fprintf('Waiting for key press, but ignoring any keys that are already down.\nRelease the pressed key now and press another key\n');
timeSecs = KbQueueWait(deviceIndex,2);
fprintf('key pressed at time %.3f seconds\n\n', timeSecs - startSecs);

% 키 입력(keystroke)을 기다립니다: 모든 키가 놓인 뒤 keydown->keyup 순서를
% 기다립니다. 보고되는 시각은 이 모드가 반환되게 만든 keyup 이벤트가 아니라
% keydown 시각입니다
fprintf('Waiting for key stroke, ignoring any keys that are already down.\nRelease the pressed key now and press another key and then release it again\n');
timeSecs = KbQueueWait(deviceIndex,3);
fprintf('key pressed at time %.3f seconds (and released again later)\n', timeSecs - startSecs);

KbQueueRelease(deviceIndex);
return
