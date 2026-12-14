function MultiTouchMinimalDemo(dev, screenId, verbose)
% MultiTouchMinimalDemo([dev][, screenId=max][, verbose=0]) - 멀티터치 터치스크린을 위한 기본 데모입니다.
%
% 실행한 뒤 ESCape 키를 누르면 종료됩니다.
%
% 화면을 터치하면 예쁘고 다채로운 행복한 blob들이
% 살아나듯 흩어지는 모습을 볼 수 있습니다 :)
%
% 이 데모는 사용 가능한 첫 번째 터치스크린을 사용하려고 시도하며,
% 터치스크린이 없으면 사용 가능한 첫 번째 터치패드를 사용합니다.
% 원하는 경우 'dev' 장치 핸들을 전달해 특정 터치 장치를 선택할 수
% 있습니다. 터치패드를 사용하려면 보통 별도의 설정이 필요합니다.
% 자세한 내용은 "help TouchInput"을 참고하세요.
%
% 표시할 화면을 지정할 수도 있습니다. 보통 터치스크린 디스플레이
% 표면의 screenId를 선택하며, 선택적 'screenId' 파라미터로 지정하거나
% 생략하면 기본값으로 최대 screenId를 선택합니다.
%
% 선택적 'verbose' 플래그를 1로 설정하면 각 터치포인트의 고유 터치
% id와 터치 업데이트 사이의 시간 델타(msec)가 출력됩니다. 'DrawText'는
% 대부분의 다른 그리기 함수보다 느리기 때문에 처리 속도가 다소
% 느려집니다.
%
% 이 데모는 현재 Linux + X11 디스플레이 시스템에서 동작하며 Linux + Wayland에서는
% 동작하지 않습니다. MS-Windows 10 이상에서도 동작합니다.
%
% 기능과 설정에 대한 배경 정보는 "help TouchInput"을 참고하세요.
%

% History:
% 05-Oct-2017 mk  Written.
% 03-Aug-2018 mk  Only exit demo on ESC key, not on all keys.
% 05-Dec-2020 mk  Add screenId selection parameter and max screenId default.

  % 유용한 PTB 기본 설정 적용:
  PsychDefaultSetup(2);

  if nargin < 1
    dev = [];
  end

  if nargin < 2 || isempty(screenId)
      screenId = max(Screen('Screens'));
  end

  if nargin < 3 || isempty(verbose)
    verbose = 0;
  end

  % 사용자가 지정한 'dev'가 없으면 자동으로 선택을 시도:
  if isempty(dev)
    % 첫 번째 터치스크린 가져오기:
    dev = min(GetTouchDeviceIndices([], 1));
  end

  if isempty(dev)
    % 터치스크린을 찾지 못하면 첫 번째 터치패드 가져오기:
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

  % 검은색 배경과 0-1 색상 범위로 기본 온스크린 창 열기:
  [w, rect] = PsychImaging('OpenWindow', screenId, 0);

  % 매끄러운 점을 그리기 위해 지원되는 최대 점 지름 가져오기:
  [~, maxSmoothPointSize] = Screen('DrawDots', w);

  % 터치 포인트 blob에 적당한 지름을 선택하되 'DrawDots'가 지원하는
  % 범위를 넘지 않도록 제한:
  baseSize = min(RectWidth(rect) / 20, maxSmoothPointSize);

  HideCursor(w);

  try
    % 창과 장치에 대한 터치 큐를 생성하고 시작:
    TouchQueueCreate(w, dev);
    TouchQueueStart(dev);

    % 시작 신호 기다리기!
    KbReleaseWait;

    % blobcol은 활성 터치 포인트와 사라지는 중인 터치 포인트를 추적:
    blobcol = {};
    buttonstate = 0;
    blobmin = inf;

    % ESCape 키로만 데모를 종료할 수 있도록 제한:
    RestrictKeysForKbCheck(KbName('ESCAPE'));

    % 메인 루프: 키를 누를 때까지 실행:
    while ~KbCheck
      % 현재 대기 중인 모든 터치 이벤트 처리:
      while TouchEventAvail(dev)
        % 다음 터치 이벤트 'evt' 처리:
        evt = TouchEventGet(dev, w);

        % 터치 blob id - 손가락이 화면에 있는 동안에는
        % 세션 내에서 최소한 고유하게 유지됨:
        id = evt.Keycode;

        % id를 낮게 유지해 반복할 blobcol 슬롯 수를 줄이고
        % 계산 시간을 절약:
        if isinf(blobmin)
          blobmin = id - 1;
        end
        id = id - blobmin;

        if evt.Type == 0
          % 터치 포인트가 아니라 터치 장치에 연결된 물리적(또는
          % 에뮬레이션된) 버튼의 누름이나 해제:
          buttonstate = evt.Pressed;
          continue;
        end

        if evt.Type == 1
          % 실제 터치 포인트는 아니지만 주 터치 포인트에 의해
          % 구동되는 시뮬레이션된 마우스 커서의 이동:
          Screen('DrawDots', w, [evt.MappedX; evt.MappedY], baseSize, [1,1,1], [], 1, 1);
          continue;
        end

        if evt.Type == 2
          % 새 터치 포인트 -> 새 blob!
          blobcol{id}.col = rand(3, 1);
          blobcol{id}.mul = 1.0;
          blobcol{id}.x = evt.MappedX;
          blobcol{id}.y = evt.MappedY;
          blobcol{id}.t = evt.Time;
          % 터치 포인트 업데이트 사이의 시간 델타(msec) 추적:
          blobcol{id}.dt = 0;
        end

        if evt.Type == 3
          % 터치 포인트 이동 -> blob 이동!
          blobcol{id}.x = evt.MappedX;
          blobcol{id}.y = evt.MappedY;
          blobcol{id}.dt = ceil((evt.Time - blobcol{id}.t) * 1000);
          blobcol{id}.t = evt.Time;
        end

        if evt.Type == 4
          % 터치 해제 - 손가락이 화면에서 떨어짐 -> 사라지는 blob!
          blobcol{id}.mul = 0.999;
          blobcol{id}.x = evt.MappedX;
          blobcol{id}.y = evt.MappedY;
        end

        if evt.Type == 5
          % 어떤 이유로 터치 데이터를 잃음:
          % 한 번의 비디오 리프레시 주기 동안 화면을 빨간색으로 즉시 칠함.
          fprintf('Ooops - Sequence data loss! 3rd party interference or overload?\n');
          Screen('FillRect', w, [1 0 0]);
          Screen('Flip', w);
          Screen('FillRect', w, 0);
          continue;
        end
      end

      % 이번 반복의 모든 터치를 처리했으므로, 살아 있는 모든 blob을
      % 새 위치에 다시 그리고 사라지는(고아가 된) blob은 서서히
      % 페이드 아웃:
      for i=1:length(blobcol)
        if ~isempty(blobcol{i}) && blobcol{i}.mul > 0.1
          % 그리기: .mul이 blob의 크기를 결정:
          Screen('DrawDots', w, [blobcol{i}.x, blobcol{i}.y], blobcol{i}.mul * baseSize, blobcol{i}.col, [], 1, 1);
          if blobcol{i}.mul < 1
            % 더 이상 터치하는 손가락이 없는 고아 blob이므로 천천히 페이드 아웃:
            blobcol{i}.mul = blobcol{i}.mul * 0.95;
          else
            % 활성 터치. 고유 터치 id와 업데이트 사이의 dT 타임스탬프 델타(msec)를 출력:
            if verbose
              Screen('DrawText', w, num2str(i), blobcol{i}.x, blobcol{i}.y, [1 1 0]);
              Screen('DrawText', w, num2str(blobcol{i}.dt), blobcol{i}.x, blobcol{i}.y - 100, [1 1 0]);
            end
          end
        else
          % 임계값 미만: blob 제거:
          blobcol{i} = [];
        end
      end

      if buttonstate
        Screen('FrameRect', w, [1, 1, 0], [], 5);
      end

      % 다시 그리기 완료 - 화면에 표시:
      Screen('Flip', w);

      % 아래 코드는 뭔가 제대로 되지 않았을 때 Windows에서
      % 자극 제시 시점 타이밍 실패를 유발하는지 확인하는 용도입니다.
      if verbose == 2 && IsWin
        WaitSecs(0.025);
        [~, ~, ~, visualtimingmaybesane] = GetMouse(w)
      end

      % 다음 터치 처리 -> 다시 그리기 -> Flip 주기:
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
end
