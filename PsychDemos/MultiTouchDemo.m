function MultiTouchDemo(dev, screenId, verbose)
% MultiTouchDemo([dev][, screenId=max][, verbose=0]) - 멀티터치 터치스크린을 위한 고급 데모입니다.
%
% 실행해 보세요. ESCape 키를 누르면 중지됩니다.
%
% 화면을 터치하고, 알록달록 귀여운 블롭(blob)들이 살아 움직이며
% 흩어지는 모습을 지켜보세요 :)
%
% 이 데모는 사용 가능한 첫 번째 터치스크린을 사용하려고 시도하며,
% 터치스크린이 없으면 사용 가능한 첫 번째 터치패드를 사용합니다.
% 'dev' 장치 핸들을 넘겨 특정 터치 장치를 선택할 수도 있습니다.
% 터치패드를 사용하려면 보통 별도의 설정이 필요합니다.
% 자세한 내용은 "help TouchInput"을 참고하세요.
%
% 선택 인자 'screenId'로 표시할 화면을 지정할 수 있습니다. 보통 터치 스크린
% 디스플레이 표면의 screenId를 지정합니다. 생략하면 기본값으로 최대 screenId를
% 선택합니다.
%
% 'verbose'를 1로 설정하면 각 터치 포인트에 관한 모든 가용 정보가
% 터치 포인트 근처에 표시됩니다. 텍스트를 너무 많이 그리면 매우 느리기 때문에
% 데모는 터치 포인트를 아주 천천히 갱신합니다!
%
% 이 데모는 터치와 그 위치, 타이밍을 추적해 표시할 뿐만 아니라,
% 접촉면의 모양 정보를 이용해 그린 사각형의 가로세로 비율로 시각화합니다.
% 접촉면의 방향 정보를 얻어 그에 맞게 그리려고 시도합니다.
% 터치 압력 정보를 얻거나 유도해 사각형의 밝기를 그에 맞게 변조합니다.
% 사용되지는 않았지만 터치 표면이 해당 정보를 제공한다면,
% 손가락이나 도구가 터치 표면 위를 떠다니는(hover) 거리 정보도 활용할 수 있습니다.
%
% 이 데모는 현재 Linux + X11 디스플레이 시스템에서 동작하며,
% Linux + Wayland에서는 동작하지 않습니다.
% MS-Windows 10 이상에서도 동작합니다.
%
% 기능과 설정에 관한 배경 정보는 "help TouchInput"을 참고하세요.
%

% History:
% 01-Oct-2017 mk  Written.
% 03-Aug-2018 mk  Only exit demo on ESC key, not on all keys. Doc fixes.
% 05-Dec-2020 mk  Add screenId selection parameter and max screenId default.

  % 유용한 PTB 기본 설정을 적용합니다:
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

  % 사용자가 'dev'를 지정하지 않았으면 자동 선택을 시도합니다:
  if isempty(dev)
    % 첫 번째 터치스크린을 가져옵니다:
    dev = min(GetTouchDeviceIndices([], 1));
  end

  if isempty(dev)
    % 첫 번째 터치패드를 가져옵니다:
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

  % 검은 배경색과 0-1 색 범위를 사용하는 기본 온스크린 창을 엽니다:
  [w, rect] = PsychImaging('OpenWindow', screenId, 0)
  baseSize = RectWidth(rect) / 20;

  % 작은 마우스 커서는 여기 있을 자리가 없습니다:
  HideCursor(w);

  % 쉽게 확대하고 회전할 수 있는 모양을 정의하기 위해 5픽셀 텍스처를 만듭니다:
  finger = Screen('MakeTexture', w, [1; 0.6; 0.4; 0.4; 0.4]);

  try
    % 창과 장치에 대한 터치 큐(touch queue)를 만들고 시작합니다:
    TouchQueueCreate(w, dev);
    TouchQueueStart(dev);

    % 시작할 준비가 될 때까지 기다립니다!
    KbReleaseWait;

    % blobcol은 활성 터치 포인트와 사라지는 중인 포인트를 추적합니다:
    blobcol = {};
    blobmin = inf;

    buttonstate = 0;
    colmap = [ 1, 0, 0; 0, 1, 0; 0, 0, 1; 1, 1, 0; 1, 0, 1; 0, 1, 1; 1, 1, 1];

    % ESCape 키만 데모를 종료할 수 있습니다:
    RestrictKeysForKbCheck(KbName('ESCAPE'));

    % 메인 루프: 키를 누를 때까지 실행합니다:
    while ~KbCheck
      % 현재 대기 중인 모든 터치 이벤트를 처리합니다:
      while TouchEventAvail(dev)
        % 다음 터치 이벤트 'evt'를 처리합니다:
        evt = TouchEventGet(dev, w);

        % 터치 블롭 id - 손가락이 화면에 머무는 동안에는
        % 세션 내에서 고유합니다:
        id = evt.Keycode;

        % id를 작게 유지해 순회할 blobcol 슬롯 수를 줄여
        % 계산 시간을 절약합니다:
        if isinf(blobmin)
          blobmin = id - 1;
        end
        id = id - blobmin;

        if evt.Type == 0
          % 터치 포인트가 아니라 터치 장치에 연결된 물리적(또는 에뮬레이트된)
          % 버튼의 누름/해제입니다:
          buttonstate = evt.Pressed;
          continue;
        end

        if evt.Type == 1
          % 실제 터치 포인트는 아니고, 주 터치 포인트에 의해 구동되는
          % 시뮬레이션된 마우스 커서의 움직임입니다:
          Screen('DrawDots', w, [evt.MappedX; evt.MappedY], baseSize, [1,1,1], [], 1, 1);
          continue;
        end

        if evt.Type == 2
          % 새 터치 포인트 -> 새 블롭!
          blobcol{id}.col = colmap(mod(id, 7) + 1, :);
          blobcol{id}.mul = 1.0;
          blobcol{id}.x = evt.MappedX;
          blobcol{id}.y = evt.MappedY;
          blobcol{id}.t = evt.Time;
          blobcol{id}.dt = 0;
        end

        if evt.Type == 3
          % 움직이는 터치 포인트 -> 움직이는 블롭!
          blobcol{id}.x = evt.MappedX;
          blobcol{id}.y = evt.MappedY;
          blobcol{id}.dt = ceil((evt.Time - blobcol{id}.t) * 1000);
          blobcol{id}.t = evt.Time;
        end

        if evt.Type == 4
          % 터치 해제 - 손가락이 화면에서 떨어짐 -> 사라지는 블롭!
          blobcol{id}.mul = 0.999;
          blobcol{id}.x = evt.MappedX;
          blobcol{id}.y = evt.MappedY;
        end

        if evt.Type == 5
          % 어떤 이유로 터치 데이터를 잃어버렸습니다:
          % 한 비디오 리프레시 주기 동안 화면을 빨갛게 채웁니다.
          fprintf('Ooops - Sequence data loss!\n');
          Screen('FillRect', w, [1 0 0]);
          Screen('Flip', w);
          Screen('FillRect', w, 0);
          continue;
        end

        if ismember(evt.Type, [2,3,4])
          evt = GetTouchValuators(evt, info);
          if isfield(evt, 'TouchMajor') && isfield(evt, 'TouchMinor')
            % 주 터치 타원의 모양을 알고 있습니다:
            if evt.TouchMajor > 0 && evt.TouchMinor > 0
              aspect = evt.TouchMajor / evt.TouchMinor;
            else
              aspect = 1;
            end

            blobcol{id}.rect = [0, 0, baseSize, baseSize * aspect];
            if isfield(evt, 'WidthMajor') && isfield(evt, 'WidthMinor')
              % 접근 타원의 모양을 알고 있습니다: 압력이 보고되지 않을 때
              % 이를 이용해 압력을 근사할 수 있습니다:
              blobcol{id}.pressure = evt.TouchMajor / evt.WidthMajor;
            else
              blobcol{id}.pressure = 1;
            end
          else
            % 모양을 모르므로 단위 모양으로 가정합니다:
            blobcol{id}.rect = [0 0  baseSize baseSize];
            blobcol{id}.pressure = 1;
          end

          if isfield(evt, 'Orientation')
            blobcol{id}.orientation = evt.Orientation;
          else
            blobcol{id}.orientation = 0;
          end

          if isfield(evt, 'Pressure')
            blobcol{id}.pressure = evt.Pressure;
          end
        end

        if verbose
          if IsOctave
            blobcol{id}.text = disp(evt);
          else
            blobcol{id}.text = evalc('disp(evt)');
          end
        end
      end

      % 이번 반복의 모든 터치가 처리되었으므로, 살아 있는 모든 블롭을
      % 새 위치에 다시 그리고 사라지는/고아가 된 블롭은 흐리게 지웁니다:
      for i=1:length(blobcol)
        if ~isempty(blobcol{i}) && blobcol{i}.mul > 0.1
          % 그립니다: .mul이 블롭의 크기를 결정합니다:
          Screen('DrawTexture', w, finger, [], CenterRectOnPointd(blobcol{i}.rect * blobcol{i}.mul, blobcol{i}.x, blobcol{i}.y), ...
                 blobcol{i}.orientation, [], [], blobcol{i}.col * blobcol{i}.pressure);
          if blobcol{i}.mul < 1
            % 더 이상 손가락이 닿지 않는 고아 블롭이므로 천천히 흐리게 만듭니다:
            blobcol{i}.mul = blobcol{i}.mul * 0.95;
          else
            % 활성 터치입니다. 고유한 터치 id와 갱신 사이의 dT 타임스탬프 차이(밀리초)를 출력합니다:
            Screen('DrawText', w, num2str(i), blobcol{i}.x, blobcol{i}.y, [1 1 0]);
            Screen('DrawText', w, num2str(blobcol{i}.dt), blobcol{i}.x, blobcol{i}.y - 100, [1 1 0]);
            if verbose
              DrawFormattedText(w, blobcol{i}.text, blobcol{i}.x, blobcol{i}.y + 30, [1 1 0]);
            end
          end
        else
          % 임계값 아래로 내려갔으므로 블롭을 제거합니다:
          blobcol{i} = [];
        end
      end

      if buttonstate
        Screen('FrameRect', w, [1, 1, 0], [], 5);
      end

      % 다시 그리기 완료 - 화면에 표시합니다:
      Screen('Flip', w);

      % 다음 터치 처리 -> 다시 그리기 -> Flip 주기로 이어집니다:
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
