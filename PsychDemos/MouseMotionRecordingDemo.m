function MouseMotionRecordingDemo
% MouseMotionRecordingDemo - KbQueue를 통해 마우스 움직임을 기록합니다.
%
% 이 데모는 Linux와 Windows에서 마우스/터치패드의 움직임 데이터를
% 아주 기본적인 방식으로 기록하는 방법을 보여 줍니다.
%
% 키보드의 아무 키나 누르면 데모가 끝납니다.
%
% 이 데모는 화면 픽셀이 아닌, 장치와 운영체제에 특화된 거리 단위로
% 장치 자체의 raw motion(원시 움직임) 기록을 요청합니다. 움직임에는
% 포인터 가속/볼리스틱스가 적용되지 않아야 합니다. 커서 위치, 누적된
% raw 위치, 보고된 raw 이동량(delta)을 비교해 출력합니다. 일부 OS와
% 장치 조합에서는 마우스 휠 움직임도 출력합니다.
%
% 특정 마우스 장치에 대해 보고된 위치를 직접 보정/매핑해야 할 수도
% 있습니다. 예를 들어 400 DPI 마우스는 1000 DPI 마우스와 다른 단위로
% 보고할 수 있습니다.
%
% 이 기능은 Apple macOS에서는 지원되지 않습니다.
%

% History:
% 25-Jul-2019  mk  Written.
% 06-Oct-2020  mk  Add timestamping/dT calculation and printing.

if IsOSX
  fprintf('Sorry, this demo does not work on macOS.\n');
  return;
end

% 모든 키보드 버튼이 떼어질 때까지 기다립니다:
KbReleaseWait;

% 첫 번째 마우스 장치를 가져옵니다:
d = GetMouseIndices;
d = d(1);

% 이 장치를 위한 키보드 큐를 만들고, 첫 3개 valuator(즉 x축, y축, 그리고
% 어쩌면 스크롤 휠 축)의 반환을 요청합니다. raw motion 이벤트 데이터(플래그 4)의
% 반환을 요청하므로 OS가 포인터 gain/가속도/볼리스틱스를 적용하지 않고,
% 반환되는 valuator는 절대적인 데스크톱 픽셀 좌표가 아닌 장치별 상대
% 움직임/이동 단위가 됩니다:
KbQueueCreate(d, [], 3, [], 4);

% 움직임 데이터 수집을 시작하고 마우스 커서를 왼쪽 위 (0,0) 위치에 둡니다:
KbQueueStart(d);
SetMouse(0,0);
[x,y] = GetMouse;
oldTime = [];
dT = 0;

fprintf('Press any key on keyboard to finish demo.\n\n');

% 키를 누를 때까지 반복합니다:
while ~KbCheck
  % 큐에 쌓인 샘플을 모두 가져옵니다:
  while KbEventAvail(d)
    evt = KbEventGet(d);

    % 모션 이벤트인가요? 다른 이벤트는 신경 쓰지 않습니다:
    if evt.Type == 1
      % 주어진 dx,dy 이동량으로부터 절대 마우스 위치 x,y를 누적합니다:
      x = x + evt.Valuators(1);
      y = y + evt.Valuators(2);

      if ~isempty(oldTime)
        dT = evt.Time - oldTime;
      end
      oldTime = evt.Time;

      if IsWin
        % 얻은 값을 출력합니다: 데스크톱 커서 위치(포인터 가속 포함),
        % 누적된 raw 장치 위치/움직임, 그리고 보고된 증분값:
        fprintf('dT=%f msecs xc=%f  yc=%f  xi=%f  yi=%f vx=%f  vy=%f  wheel %f\n', dT * 1000, evt.X, evt.Y, x, y, ...
                evt.Valuators(1), evt.Valuators(2), evt.Valuators(3));
      else
        % Linux/X11의 raw 모드에서는 별도의 커서 위치가 보고되지 않으므로
        % 이를 건너뜁니다. 휠 위치는 valuator 4에 해당하므로 그것도 제외합니다.
        fprintf('dT=%f msecs xi=%f  yi=%f vx=%f  vy=%f\n', dT * 1000, x, y, ...
                evt.Valuators(1), evt.Valuators(2));
      end
    end
  end
end

% 끝났습니다. 데이터 수집을 중지하고 정리합니다:
KbQueueStop(d);
KbQueueRelease(d);

fprintf('\nDone, bye!\n\n');
