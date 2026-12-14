function VideoOfflineCaptureDemo(fullscreen, fullsize, roi, deviceId)
% 내장 GStreamer 비디오 캡처 엔진을 이용해 먼저 메모리로 캡처한 뒤,
% 캡처가 끝난 다음에 해당 비디오 텍스처를 가져오는 방법을
% 보여줍니다.
% VideoOfflineCaptureDemo([fullscreen=0][, fullsize=0][, roi=[0 0 640 480]][,deviceId=0])
%
% VideoOfflineCaptureDemo는 컴퓨터에 연결된 첫 번째 지원 카메라
% (예: Apple Macintosh의 내장 iSight)를 초기화한 다음, 키를 누를 때까지
% 영상을 메모리에 녹화합니다. 그런 다음 이전에 녹화한 모든 이미지를
% 가져와 표시하고 종료합니다. 표시 중에는 키보드의 아무 키나 눌러
% 중단할 수 있습니다.
%
% 기본적으로 지원되는 최대 프레임레이트(framerate)를 요청하며,
% 캡처한 각 이미지의 timecode와 프레임 간 간격(interframe interval)을
% 화면 왼쪽 위에 표시합니다.
%
% ImagingVideoCaptureDemo, VideoDelayloopMiniDemo 등 몇 가지 다른
% 유용한 데모도 참고하십시오.
%
% 선택적 파라미터:
%
% 'fullscreen' 0이 아닌 값으로 설정하면 이미지를 평소처럼 전체 화면
% (fullscreen) 창에 표시하고, 그렇지 않으면 일반 GUI 창을 사용합니다.
%
% 'fullsize' 1로 설정하면 카메라 이미지를 원본 종횡비를 유지하면서
% 전체 화면 해상도로 확대해 화면 영역을 최대한 채웁니다.
%
% 'roi' 카메라에서 표시할 직사각형 하위 영역을 선택합니다. 기본값은
% [0 0 640 480] 직사각형, 즉 640 x 480 픽셀 해상도 카메라의 전체 영역입니다.
% 일부 카메라 드라이버는 버그가 있어 모든 설정에서 잘 동작하지 않을 수 있으므로
% 이 파라미터를 조정해야 할 수도 있습니다.
%
% 'deviceId' 비디오 캡처 장치의 장치 인덱스입니다. 기본값은 시스템 기본 장치입니다.
%

% History:
% 17.04.2011  mk   Written.

AssertOpenGL;

if nargin < 1
  fullscreen=[];
end

if isempty(fullscreen)
  fullscreen=0;
end;

if nargin < 2
  fullsize=[];
end

if isempty(fullsize)
  fullsize=0;
end

if nargin < 3
  roi = [];
end

if nargin < 4 || isempty(deviceId)
  deviceId = [];
end

screenid=max(Screen('Screens'));

try
  if fullscreen<1
    win=Screen('OpenWindow', screenid, 0, [0 0 800 600]);
  else
    win=Screen('OpenWindow', screenid, 0);
  end

  % 빈 화면으로 첫 Flip 수행:
  Screen('Flip',win);

  % 안내 텍스트의 글자 크기 설정. 24픽셀은 Linux에서도 적당합니다.
  Screen('TextSize', win, 24);

  % 지정한 캡처 장치 'deviceId'에서 지정한 해상도와 관심 영역 'roi'로
  % framegrabber를 엽니다. 캡처 엔진 유형 '3'(GStreamer 엔진)을 강제로
  % 사용합니다. 오프라인 캡처를 지원하는 것은 이 엔진뿐입니다:
  grabber = Screen('OpenVideoCapture', win, deviceId, roi, [], [], [], [], [], 3);

  % 최대 프레임레이트로 비디오 캡처 시작. 프레임을 버리지 않고 모두 보관합니다:
  [fps, t] = Screen('StartVideoCapture', grabber, realmax, 0);

  % 사용자가 캡처를 중지할 때까지 대기:
  DrawFormattedText(win, 'Video capture active.\nPress any key to stop capture\nand start display of the results.', 'center', 'center', 255);
  Screen('Flip', win);
  KbStrokeWait;

  % 내부에 저장된 프레임을 버리지 않고 비디오 캡처를 중지합니다. 나중에 가져오기 위해서입니다:
  Screen('StopVideoCapture', grabber, 0);

  % 가져오기(fetch) 루프: 키를 누르거나 모든 이미지를 다 쓸 때까지
  % 캡처한 이미지를 가져와 표시합니다:
  dstRect = [];
  oldpts = 0;
  count = 0;
  tex=0;

  while 1
    if KbCheck
      break;
    end;

    [tex pts nrpending] = Screen('GetCapturedImage', win, grabber, [], tex); %#ok<NASGU>

    if tex > 0
      % 필요하면 변환을 처음 한 번 설정:
      if fullsize && (count == 0)
        texrect = Screen('Rect', tex);
        winrect = Screen('Rect', win);
        sf = min([RectWidth(winrect) / RectWidth(texrect) , RectHeight(winrect) / RectHeight(texrect)]);
        dstRect = CenterRect(ScaleRect(texrect, sf, sf) , winrect);
      end

      % framegrabber에서 새 텍스처 그리기.
      Screen('DrawTexture', win, tex, [], dstRect);

      % 캡처 시작 이후 경과 시간(delta)으로 pts 출력:
      Screen('DrawText', win, sprintf('%.4f', pts - t), 0, 0, 255);
      if count>0
        % delta 계산:
        delta = (pts - oldpts) * 1000;
        oldpts = pts;
        % 연속 프레임 간 delta를 밀리초(msec) 단위로 표시:
        Screen('DrawText', win, sprintf('%.4f', delta), 0, 20, 255);
      end

      % 화면에 표시.
      Screen('Flip', win);
    else
      % 가져오기 완료.
      break;
    end

    count = count + 1;
  end

  % 캡처 장치 닫기: 아직 가져오지 않은 이미지는 모두 해제됩니다:
  Screen('CloseVideoCapture', grabber);

  % 창 닫고 정리.
  sca;
catch
  sca;
end
