function VideoDVCamCaptureDemo(fullscreen, fullsize, roi, depth, deviceId, moviename)
% DV 소비자용 카메라와 함께 내장 비디오 캡처 엔진을 간단히 사용하는 방법을
% 보여 줍니다.
%
% VideoDVCamCaptureDemo([fullscreen=0][, fullsize=0][, roi][, deviceId=0][, moviename])
%
% 참고: 2014년 10월 기준으로 DV 비디오 카메라 캡처는 MS-Windows에서 전혀
% 테스트되지 않았습니다. 현재 GStreamer-1이 MS-Windows용 비디오 캡처
% 플러그인을 제공하지 않기 때문입니다. 새로운 GStreamer-1 비디오 캡처 엔진을
% 사용하는 Apple OSX 10.9.5 Mavericks에서는 DV 비디오 캡처가 Psychtoolbox에서도,
% GStreamer 명령줄 도구나 다른 독립 오픈소스 비디오 캡처 애플리케이션에서도
% 동작하지 않았습니다. Apple의 Facetime 앱만이 DV 카메라에서 간신히 쓸 만한
% 비디오 스트림을 얻어낼 수 있었습니다. 이 특정 데모를 Linux에서 테스트한
% 결과는 엇갈렸습니다. 다만 Linux에서는 카메라를 일반 비디오 소스로 노출하면
% 새 백엔드에서 어느 정도 안정적으로 동작하게 만드는 약간 편법적인 방법이
% 있습니다. 그러면 이 데모처럼 특별한 처리 없이도 모든 일반 비디오
% 캡처/녹화/처리 데모를 DV 캡처에 사용할 수 있습니다. Linux에서 안정적인 DV
% 설정을 위한 자세한 방법은 아래 섹션을 참고하십시오.
%
% VideoDVCamCaptureDemo는 처음 연결되어 지원되는 DV firewire 소비자용
% 카메라를 초기화한 뒤, 그 비디오 영상을 Psychtoolbox 창에 표시합니다. ESCape
% 키를 누르면 데모가 종료됩니다.
%
% 선택적 파라미터:
%
% 'fullscreen'을 0이 아닌 값으로 설정하면 평소처럼 전체 화면 창에 영상을
% 표시하고, 그렇지 않으면 일반 GUI 창을 사용합니다.
%
% 'fullsize'를 1로 설정하면 카메라 영상을 전체 화면 해상도로 확대합니다.
% 즉, 원래 화면비(aspect ratio)를 유지하면서 화면 영역을 최대한 채웁니다.
%
% 'roi'는 PAL-DV 카메라이면 [0 0 720 576], NTSC-DV 카메라이면
% [0 0 720 480]으로 설정합니다. 생략하면 기본값은 PAL입니다.
%
% 'deviceId'는 비디오 캡처 장치의 장치 인덱스입니다. 기본값은 시스템 기본
% 장치입니다. 여기에 gst-launch 스타일 문자열을 지정해 비디오 소스를 직접
% 정의할 수도 있습니다. 또는 특별한 문자열 deviceId = 'X'로 설정하면
% 운영체제별로 알맞은 내장 spec 문자열을 사용합니다.
%
% 'moviename'은 비디오를 녹화할 대상 movie 파일의 파일명을 선택하는
% 문자열입니다. 기본값은 없음, 즉 비디오 녹화를 하지 않습니다.
%
% VideoDVCamCaptureDemo에서는 소비자용 DV 카메라가 아닌 특별한 비디오 소스,
% 즉 사용자 지정 GStreamer 비디오 소스 bin이 필요한 소스에서의 비디오 캡처도
% 테스트할 수 있습니다. 이런 설정은 bin spec 문자열과 다른 파라미터를 데모
% 파라미터로 지정해 테스트합니다. 예를 들어 다음 호출은 H264 비디오로
% 인코딩되어 TCP-IP 프로토콜을 통해 네트워크로 전송되는 비디오 스트림,
% 즉 TCP로 캡슐화된 H264 비디오 스트림을 캡처하려고 시도합니다:
%
% VideoDVCamCaptureDemo([], [], [0 0 320 240], 6, 'tcpclientsrc port=8554 host=localhost ! h264parse ! avdec_h264 name=ptbdvsource');
%
% 이 호출은 이름이 'localhost'(로컬 머신)인 컴퓨터의 8554 포트에서 TCP
% 스트림을 받습니다. 스트림은 H264에서 색상 형식 6 - YUV-I420 -으로
% 디코딩되며, 비디오 프레임 크기는 320 x 240 픽셀입니다. 테스트 목적으로
% 터미널 창에서 다음 GStreamer 명령줄을 입력하면 테스트 비디오 스트림을
% 생성해 로컬 머신 'localhost'의 8554 포트에서 H264 인코딩 TCP-IP 스트림으로
% 보낼 수 있고, 위에서 보여 준 것처럼 VideoDVCamCaptureDemo로 받을 수
% 있습니다:
%
% gst-launch-1.0 videotestsrc horizontal-speed=5 ! x264enc tune="zerolatency" threads=1 ! video/x-h264,stream-format=byte-stream ! tcpserversink port=8554
%
% 이런 사용자 지정 설정의 한 활용 사례는 Psychtoolbox 포럼의 메시지 #18807을
% 포함한 토론 스레드에서 볼 수 있습니다. 거기서는 비디오 소스가 로봇에 연결된
% IP 카메라로, Psychtoolbox를 실행하는 컴퓨터가 네트워크를 통해 H264 비디오를
% 전송받습니다.
%
%
%
%
% 새로운 GStreamer-1 비디오 백엔드와 함께 사용하는 Linux용 루프백(loopback)
% 설정:
%
% 이 특정 구성은 적어도 Ubuntu 14.04 LTS에 Sony PAL-DV firewire 카메라를
% 연결한 환경에서 동작하는 것으로 확인되었습니다. 아래 설정 단계를 따라 하면
% 기본 VideoCaptureDemo, VideoRecordingDemo 등과 같은 데모들이 DV 카메라에
% 대한 특별한 구성이나 처리 없이도 동작했습니다.
%
% 여기서는 Video4Linux2 루프백 커널 모듈을 설치해야 합니다. 그러면 가상 비디오
% 소스를 만들 수 있고, Psychtoolbox는 그 소스에서 라이브 비디오를
% 읽고/캡처하고/처리하고/녹화할 수 있습니다. 그런 다음 외부 애플리케이션이 그
% 가상 소스로 비디오를 공급할 수 있습니다. 이어서 외부 명령줄 DV 캡처
% 세션을 비디오 소스로 연결합니다.
%
% 1. 커널 모듈을 설치하고 로드되도록 패키지 "v4l2loopback-dkms"를 설치합니다.
%    Ubuntu 14.04-LTS 이상 배포판에서는 "sudo apt-get install v4l2loopback-dkms"로
%    충분할 것입니다. 이 패키지는 Debian이나 다른 Debian/Ubuntu 파생 배포판
%    등에서도 사용할 수 있을 것입니다. 또는 프로젝트 홈페이지에서 최신 버전
%    소스 코드를 받아 컴파일해 설치할 수도 있습니다:
%    https://github.com/umlaeute/v4l2loopback
%
% 2. 처음 사용할 때 "sudo modprobe v4l2loopback"이 필요할 수도 있고 아닐 수도
%    있습니다.
%
% 3. 그다음 터미널 창에서 GStreamer 비디오 캡처 파이프라인을 실행해 DV
%    카메라에 연결하고, 라이브 비디오를 캡처해 가상 비디오 루프백 장치로
%    보냅니다. 예시 실행 명령은 다음과 같습니다:
%
%    gst-launch dv1394src ! dvdemux ! dvdec ! v4l2sink device=/dev/video0
%
%    그러면 처음 연결된 DV 카메라의 라이브 영상이 /dev/video0에서 사용
%    가능해집니다. 더 자세한 설명은
%    https://github.com/umlaeute/v4l2loopback/wiki 를 참고하십시오.
%
%    GStreamer-1에서 이 방법이 동작하지 않으면, 이미 설치된 GStreamer-1에
%    더해 예전 GStreamer-0.10도 설치하고, gst-launch 명령 대신 gst-launch-0.10
%    명령을 사용해 예전 구현을 선택해야 할 수 있습니다.
%
% 4. 이제 Psychtoolbox 비디오 캡처 함수가 "Dummy video device 0000" 같은
%    이름의 새 가상 비디오 캡처 장치(또는 직접 정의한 이름)를 보고 사용할 수
%    있어야 합니다. Psychtoolbox는 그 장치, 즉 DV 비디오 카메라에서 비디오를
%    캡처하거나 녹화할 수 있어야 합니다.
%
%    v4l2loopback Wiki에는 여러 DV 비디오 카메라에서 캡처하는 등 더 정교한
%    설정이 설명되어 있습니다.
%

% History:
% 27-Dec-2013  mk  Written.
% 26-Aug-2014  mk  Adapted to GStreamer-1.4.0+ backend.
% 19-Sep-2014  mk  Update instructions for GStreamer-1.x, drop dead code for GStreamer-1.
% 05-Oct-2014  mk  Clarify OSX doesn't work at all. Deuglify help text formatting a bit.
% 02-Mar-2015  mk  Add example use case "video streaming over TCP network" to help text.

PsychDefaultSetup(1);

if nargin < 1
    fullscreen=[];
end

if isempty(fullscreen)
    fullscreen=0;
end

if nargin < 2
    fullsize=[];
end

if isempty(fullsize)
    fullsize=0;
end

if nargin < 3 || isempty(roi)
    % 비디오 해상도를 명시한 roi를 반드시 설정해야 합니다. 선택지는 두 가지뿐입니다.
    % PAL DV 카메라용 720 x 576, NTSC DV 카메라용 720 x 480입니다.
    % PAL을 선택합니다:
    roi = [0 0 720 576];
end

if nargin < 4
    depth = [];
end

if nargin < 5
    deviceId = [];
end

if nargin < 6
    moviename = [];
end

recordingflags = 0;
screenid=max(Screen('Screens'));

try
    if fullscreen<1
        win=Screen('OpenWindow', screenid, 0, [0 0 800 600]);
    else
        win=Screen('OpenWindow', screenid, 0);
    end;
    
    % 빈 화면으로 첫 Flip을 수행합니다:
    Screen('Flip',win);
    
    % 정보 텍스트의 글자 크기를 24픽셀로 설정합니다.
    Screen('TextSize', win, 24);
    
    % 비디오 소스에 gst-launch 스타일 spec 사용을 요청했습니까? deviceId가
    % 실제로 문자열이면 이를 의미합니다:
    if ischar(deviceId)
      % 예. 의미 있는 spec 문자열입니까, 아니면 더미 문자 하나뿐입니까?
      if length(deviceId) < 2
        % 더미인 경우: 하드코딩된 "동작 확인된" 예시 문자열로 바꿉니다:
        
        if IsLinux
          % Linux에서는 다음 중 어느 것이든 동작합니다:
          capturebinspec = 'dv1394src ! dvdemux ! dvdec name=ptbdvsource';
          %capturebinspec = 'dv1394src ! video/x-dv ! dvdemux ! dvdec name=ptbdvsource';
          %capturebinspec = 'dv1394src ! dvdemux ! avdec_dvvideo name=ptbdvsource';
        end
        
        if IsWin
          % Sony PAL-DV 카메라로 테스트한 결과, MS-Windows에서 동작할 것입니다:
          capturebinspec = 'dshowvideosrc ! dvdemux ! avdec_dvvideo name=ptbdvsource';
          
          if Is64Bit
              warning('To our knowledge (as of August 2014, GStreamer-1.4.0) video capture is not yet\nsupported on MS-Windows, so this will likely fail.\n');
          end
        end
        
        if IsOSX
          % OSX에서는 (되긴 한다면) 이것이 동작할 것입니다. 동작하지 않으면 끝장입니다(테스트 안 됨):
          warning('To our knowledge (as of October 2014, GStreamer-1.4.0) video capture from DV cameras on OSX does not work correctly, so this will likely fail.\n');
          capturebinspec = 'avfvideosrc name=ptbdvsource';
        end
      else
        % 실제 문자열이면 그대로 사용합니다.
        capturebinspec = deviceId;
      end

      if isempty(roi)
        error('You *must* specify a roi of [0 0 720 576] for PAL-DV or [0 0 720 480] for NTSC-DV if you define your own video capture source via deviceId as a string!');
      end

      % capturebinspec을 비디오 소스로 사용할 gst-launch 스타일 캡처 bin spec으로 지정합니다:
      Screen('SetVideoCaptureParameter', -1, sprintf('SetNextCaptureBinSpec=%s', capturebinspec));

      % spec 문자열을 사용해야 한다고 Screen()에 알립니다. 특수 deviceId -9를 통해 전달합니다:
      deviceId = -9;
    end

    % DV 카메라를 엽니다: 현재 DV 카메라를 지원하는 것은 GStreamer뿐이므로 항상 engineId 3을 사용합니다:
    grabber = Screen('OpenVideoCapture', win, deviceId, roi, depth, [], [], moviename, recordingflags, 3);

    % DV 카메라는 fps가 고정되어 있으므로 여기서는 목표 fps를 설정하지 않습니다. 대신
    % "알아서 적절히 하라"는 의미의 'realmax' 조커 값을 사용합니다.
    Screen('StartVideoCapture', grabber, realmax, 1);

    dstRect = [];
    oldpts = 0;
    count = 0;
    t=GetSecs;
    
    % 최대 600초 동안 또는 키를 누를 때까지 실행합니다:
    while (GetSecs - t) < 600
        if KbCheck(-1)
            break;
        end
        
        [tex pts nrdropped,intensity]=Screen('GetCapturedImage', win, grabber, 1); %#ok<ASGLU,NASGU>
        % fprintf('tex = %i  pts = %f nrdropped = %i\n', tex, pts, nrdropped);
        
        if tex > 0
            % 필요하면 변환을 처음 한 번 설정합니다:
            if fullsize && (count == 0)
                texrect = Screen('Rect', tex);
                winrect = Screen('Rect', win);
                sf = min([RectWidth(winrect) / RectWidth(texrect) , RectHeight(winrect) / RectHeight(texrect)]);
                dstRect = CenterRect(ScaleRect(texrect, sf, sf) , winrect);
            end
            
            % texinfo = Screen('Getwindowinfo', tex)
            % outintens = intensity
            
            % 프레임 그래버에서 가져온 새 텍스처를 그립니다.
            Screen('DrawTexture', win, tex, [], dstRect);
            
            % pts를 출력합니다:
            Screen('DrawText', win, sprintf('%.4f', pts), 0, 0, 255);
            if count > 0
                % 차이(delta)를 계산합니다:
                delta = (pts - oldpts) * 1000;
                oldpts = pts;
                Screen('DrawText', win, sprintf('%.4f', delta), 0, 20, 255);
            end
            
            % 화면에 표시합니다.
            Screen('Flip', win);
            Screen('Close', tex);
        end
        count = count + 1;
    end
    telapsed = GetSecs - t %#ok<NOPRT>
    
    Screen('StopVideoCapture', grabber);
    Screen('CloseVideoCapture', grabber);
    
    sca;
    avgfps = count / telapsed %#ok<NOPRT,NASGU>
catch %#ok<CTCH>
    sca;
end
