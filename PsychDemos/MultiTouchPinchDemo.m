function MultiTouchPinchDemo(dev, screenId, debug)
% MultiTouchPinchDemo([dev][, screenId=max][, debug=0]) - 멀티터치 터치스크린을 위한 기본 데모입니다.
%
% 실행한 뒤 ESCape 키를 누르거나 데모 시행을 10번 마치면 종료됩니다.
%
% 이 데모는 "두 손가락으로 집기(pinch)"를 감지하는 간단한 코드 구현을 보여줍니다.
% 화면의 임의 위치에 선분을 그린 뒤, 사용자가 손가락 두 개를 터치스크린에 대고
% 그 선분을 손가락 사이에 "끼워" 주기를 기대합니다. 두 손가락이 충분히 가까워지고
% 선분이 두 손가락 사이에 들어오면 한 시행이 완료됩니다.
%
% 다음에서 소개된 선분 교차 과제에서 아이디어를 얻었습니다:
% https://psychtoolbox.discourse.group/t/help-with-multitouch/4953
%
% 이 데모는 사용 가능한 첫 번째 터치스크린을 사용하려고 시도하며, 터치스크린이
% 없으면 사용 가능한 첫 번째 터치패드를 사용합니다. 'dev' 기기 핸들을 직접 넘겨
% 특정 터치 기기를 선택할 수도 있습니다. 터치패드를 쓰려면 보통 별도의 설정이
% 필요합니다. 자세한 내용은 "help TouchInput"을 참고하세요.
%
% 화면에 표시할 특정 화면을 선택할 수도 있습니다. 보통 터치스크린 디스플레이
% 표면의 screenId를 지정하며, 선택적 'screenId' 파라미터로 넘깁니다. 생략하면
% 최대 screenId(기본값)가 선택됩니다.
%
% 이 데모는 현재 Linux + X11 디스플레이 시스템에서 동작하며, Linux + Wayland에서는
% 동작하지 않습니다. MS-Windows 10 이상에서도 동작합니다.
%
% 기능과 설치 설정에 대한 배경 정보는 "help TouchInput"을 참고하세요.
%

% History:
% 27-Apr-2023 mk  Written. Derived from MultiTouchMinimalDemo.

% 유용한 PTB 기본값을 설정합니다:
PsychDefaultSetup(2);

if nargin < 1
    dev = [];
end

if nargin < 2 || isempty(screenId)
    screenId = max(Screen('Screens'));
end

if nargin < 3 || isempty(debug)
    debug = 0;
end

% 사용자가 'dev'를 지정하지 않았다면 자동으로 선택해 봅니다:
if isempty(dev)
    % 첫 번째 터치스크린을 가져옵니다:
    dev = min(GetTouchDeviceIndices([], 1));
end

if isempty(dev)
    % 터치스크린을 찾지 못했다면 첫 번째 터치패드를 가져옵니다:
    dev = min(GetTouchDeviceIndices([], 0));
end

if isempty(dev) || ~ismember(dev, GetTouchDeviceIndices)
    fprintf('No touch input device found, or invalid dev given. Bye.\n');
    return;
else
    fprintf('Touch device properties:\n');
    info = GetTouchDeviceInfo(dev);
    disp(info);
end

% 검은색 배경과 0-1 색상 범위를 쓰는 기본 onscreen window를 엽니다:
[w, rect] = PsychImaging('OpenWindow', screenId, 0);
HideCursor(w);

% 매끄러운 점을 그리기 위해 지원되는 최대 점 지름을 가져옵니다:
[~, maxSmoothPointSize] = Screen('DrawDots', w);

% 터치 지점을 표시할 적당한 지름을 고르되, 'DrawDots'가 지원하는 최대값을 넘지 않게 합니다:
baseSize = min(RectWidth(rect) / 20, maxSmoothPointSize);

try
    % ESCape 키로만 데모를 종료할 수 있게 합니다:
    RestrictKeysForKbCheck(KbName('ESCAPE'));

    % 창과 기기에 대한 터치 큐를 만들고 시작합니다:
    TouchQueueCreate(w, dev);
    TouchQueueStart(dev);
    
    % 시작할 준비가 될 때까지 기다립니다!
    KbReleaseWait;
    
    % 시행 10회:
    for trial=1:10
        % touch는 현재 활성화된 터치 지점들을 추적합니다:
        touch = {};
        touches = [];
        intersectPoint = [];

        % 임의 위치에 선분을 선택합니다:
        l1 = [rand() * 200 + 200, rand() * 800 + 200];
        l2 = [rand() * 800 + 200, rand() * 800 + 200];

        % 이번 시행의 반복: 키를 누르거나 선분이 이등분될 때까지 실행합니다.
        while ~KbCheck && (isempty(intersectPoint) || ~isempty(touches))
            % 현재 대기 중인 터치 이벤트를 모두 처리합니다:
            while TouchEventAvail(dev)
                % 다음 터치 이벤트 'evt'를 처리합니다:
                evt = TouchEventGet(dev, w);
                
                if evt.Type < 2
                    % 터치 지점이 아니라 다른 이벤트이면:
                    continue;
                end
                
                % 터치 blob id - 세션 내에서 고유한 값:
                id = evt.Keycode;
                
                % 이미 알고 있는 터치 목록에 있나요? 있으면 참조할 idx를 찾습니다:
                idx = find(touches == id);
                
                % 새 터치 지점이고, 아직 원하는 두 터치가 모두 등록되지 않았나요?
                if evt.Type == 2 && length(touches) < 2 && isempty(idx)
                    % 목록 끝에 추가합니다:
                    touches(end+1) = id;
                    idx = length(touches);
                    
                    touch{idx}.col = rand(3, 1);
                    touch{idx}.x = evt.MappedX;
                    touch{idx}.y = evt.MappedY;
                    touch{idx}.t = evt.Time;
                end
                
                % 알고 있는 터치 지점이 이동 중인가요?
                if evt.Type == 3 && ~isempty(idx)
                    touch{idx}.x = evt.MappedX;
                    touch{idx}.y = evt.MappedY;
                    touch{idx}.t = evt.Time;
                end
                
                % 알고 있는 터치가 해제되었나요?
                if evt.Type == 4 && ~isempty(idx)
                    % 목록에서 제거합니다:
                    touches = touches(touches ~= id);
                    
                    % 추적 배열에서 제거하고, 필요하면 항목을 재배치합니다:
                    if idx == 1 && length(touch) > 1
                        touch{1} = touch{2};
                    end
                    touch{2} = [];
                end
            end
            
            % 알고 있는 모든 활성 터치 지점을 그립니다:
            for i = 1:length(touches)
                Screen('DrawDots', w, [touch{i}.x, touch{i}.y], 3 * baseSize, touch{i}.col, [], 1, 1);
            end

            % 두 손가락 사이의 "자르는 선"을 시각화합니다:
            Screen('DrawLine', w, [0 1 0], l1(1), l1(2), l2(1), l2(2), 2);

            % 원하는 대로 정확히 두 개의 터치인가요?
            if length(touches) == 2
                % 중간점을 찾아 그리고, 두 손가락 사이의 거리를 계산합니다:
                t1 = [touch{1}.x, touch{1}.y];
                t2 = [touch{2}.x, touch{2}.y];
                
                distance = norm(t1 - t2);
                midpoint = mean([t1; t2]);
                
                % 중간점과 두 손가락을 잇는 선을 표시하고, 두 손가락 사이의 거리를
                % 픽셀 단위로 출력합니다:
                Screen('DrawDots', w, [midpoint(1), midpoint(2)], 1 * baseSize, [0 1 0], [], 1, 1);
                Screen('DrawLine', w, [1 0 0], t1(1), t1(2), t2(1), t2(2), 2);
                Screen('DrawText', w, num2str(distance), midpoint(1), midpoint(2), [1 1 0]);

                % 충분히 가깝게 집었나요?
                if distance < 600 && isempty(intersectPoint)
                    % 아래 선분 교차 코드 조각은 다음 출처의 linexline.m 함수 일부를
                    % 복사해 온 것이며, 원문의 라이선스·저작권 고지를 그대로 유지합니다:
                    % https://github.com/preethamam/Line2Line-IntersectionPoint
                    %
                    % The code is is licensed under the BSD 2-Clause License, and
                    % Copyright (c) 2022, Preetham Manjunatha.
                    % SPDX license identifier "BSD-2"
                    % See: https://spdx.org/licenses/BSD-2-Clause.html

                    x1=t1(1);
                    x2=t2(1);
                    x3=l1(1);
                    x4=l2(1);
                    y1=t1(2);
                    y2=t2(2);
                    y3=l1(2);
                    y4=l2(2);

                    % 선분 교차 파라미터를 구합니다:
                    u = ((x1-x3)*(y1-y2) - (y1-y3)*(x1-x2)) / ((x1-x2)*(y3-y4)-(y1-y2)*(x3-x4));
                    t = ((x1-x3)*(y3-y4) - (y1-y3)*(x3-x4)) / ((x1-x2)*(y3-y4)-(y1-y2)*(x3-x4));
                    
                    % 교차점이 실제로 두 선분 위에 있나요?
                    if (u >= 0 && u <= 1.0) && (t >= 0 && t <= 1.0)
                        % 예. 교차점을 계산해 저장합니다:
                        xi = ((x3 + u * (x4-x3)) + (x1 + t * (x2-x1))) / 2; 
                        yi = ((y3 + u * (y4-y3)) + (y1 + t * (y2-y1))) / 2;
                        intersectPoint = [xi,yi];
                    end
                end
            end

            % 유효한 교차점이 생겼나요?
            if ~isempty(intersectPoint)
                % 선분 위에 교차점을 표시하고, 피험자에게 손가락을 떼라고 안내합니다:
                Screen('DrawDots', w, intersectPoint, 1 * baseSize, [0 1 1], [], 1, 1);
                DrawFormattedText(w, 'Well done! Lift fingers for next trial!', 'center', 'center', 1);

                % TODO: 이번 시행 결과에 타임스탬프, 거리, intersectPoint 및 기타 정보를
                % 함께 저장합니다:
            else
                DrawFormattedText(w, 'Pinch the line between two fingers!', 'center', 'center', 1);
            end

            % 다시 그리기를 마쳤으니 화면에 표시합니다:
            Screen('Flip', w);
            
            % 아래 코드는 디버깅 시 뭔가 잘못된 부분을 찾기 위해 MS Windows의 debug 수준 1에서
            % 자극 제시 시점(onset) 타이밍 실패를 일부러 유발합니다.
            if debug && IsWin
                WaitSecs(0.025);
                [~, ~, ~, visualtimingmaybesane] = GetMouse(w)
            end
            
            % 다음 터치 처리 -> 다시 그리기 -> flip 주기로 넘어갑니다:
        end

        % 시행 종료.
        % TODO 데이터 저장...

        % 다음 시행:
    end

    TouchQueueStop(dev);
    TouchQueueRelease(dev);
    RestrictKeysForKbCheck([]);
    ShowCursor(w);
    sca;
catch
    TouchQueueRelease(dev);
    RestrictKeysForKbCheck([]);
    sca;
    psychrethrow(psychlasterror);
end
