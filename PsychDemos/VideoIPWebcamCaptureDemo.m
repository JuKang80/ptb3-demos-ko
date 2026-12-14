function VideoIPWebcamCaptureDemo(videourl, fullscreen, fullsize, moviename)
% Android IPWebcam 앱과 함께 내장 비디오 캡처 엔진을 사용하는 방법, 또는
% GStreamer 화면 캡처(screencast) 같은 로컬 비디오 루프백(loopback) 소스를
% 사용하는 방법을 보여줍니다.
%
% VideoIPWebcamCaptureDemo([videourl='http://192.168.178.22:8080/videofeed'][fullscreen=0][, fullsize=1][, moviename])
%
% 'videourl'을 생략하거나 URL을 주면, VideoIPWebcamCaptureDemo은 Google Play
% 스토어에서 제공되는 Android IPWebcam 애플리케이션으로 Android 기기에서
% 스트리밍된 IP 웹 비디오 스트림에 연결합니다:
%
% https://play.google.com/store/apps/details?id=com.pas.webcam&hl=en
%
% 그런 다음 비디오 스트림을 Psychtoolbox 창에 표시합니다.
% ESCape 키를 누르면 데모가 종료됩니다.
%
% 이 데모는 Ubuntu Linux 14.04.5-LTS에서 성공적으로 테스트되었지만,
% 설치된 GStreamer 프레임워크가 필요한 플러그인을 제공한다면 OSX와 Windows에서도
% 아마 동작할 것입니다.
%
% videourl로 값 1을 주면 VideoIPWebcamCaptureDemo은 포트 8554에서 실행 중인
% 로컬 비디오 소스에서 비디오를 가져오려고 시도합니다. 예를 들어 Linux에서는
% 터미널 창에서 다음 명령을 사용해 데스크톱 화면을 640x480 픽셀 해상도,
% 목표 프레임레이트 30 fps로 8554 포트로 전송하는 화면 캡처(screencast)를
% 실행할 수 있습니다:
%
% gst-launch-1.0 ximagesrc xname="Psychophysics Toolbox - Yahoo Groups - Mozilla Firefox" use-damage=0 ! video/x-raw,framerate=30/1 ! videoscale method=0 ! video/x-raw,width=640,height=480  ! videoconvert ! x264enc tune="zerolatency" threads=1 ! video/x-h264,stream-format=byte-stream ! tcpserversink port=8554
%
% 이 예시는 제목이 "Psychophysics Toolbox - Yahoo Groups - Mozilla Firefox"인
% Mozilla Firefox 창에서만 캡처합니다.
%
% 다음은 MS-Windows에서 화면 캡처를 달성할 수 있는 유사한 명령이지만, 테스트되지는 않았습니다:
%
% gst-launch-1.0 gdiscreencapsrc ! video/x-raw,framerate=30/1 ! videoscale method=0 ! video/x-raw,width=640,height=480  ! videoconvert ! x264enc tune="zerolatency" threads=1 ! video/x-h264,stream-format=byte-stream ! tcpserversink port=8554
%
%
% 선택 매개변수:
%
% 'videourl' 설정하지 않으면 'http://192.168.178.22:8080/videofeed'이 기본값입니다.
% IP Webcam의 URL 대신 값 1을 전달해 위에서 설명한 것처럼 로컬 비디오 루프백(예: 화면 캡처)을
% 사용할 수도 있습니다.
%
% 'fullscreen' 0이 아닌 값으로 설정하면 평소처럼 전체 화면 창에 이미지를 표시하고,
% 그렇지 않으면 일반 GUI 창을 사용합니다.
%
% 'fullsize' 1로 설정하면 카메라 이미지를 전체 화면 해상도까지 확대해서, 원래의
% 화면비(aspect ratio)를 유지한 채 최대한 많은 표시 영역을 채웁니다.
%
% 'moviename' 비디오를 기록할 대상 동영상 파일의 파일 이름을 선택하는 문자열입니다.
% 기본값은 없음, 즉 비디오 기록을 하지 않습니다. 비디오 기록에 대한 더 자세한 내용은
% 'help VideoRecording'을 참고하세요.
%
% 이런 사용자 정의 설정의 한 활용 사례는 Psychtoolbox 포럼의 메시지 #20942가
% 포함된 토론 스레드에서 볼 수 있습니다.
%
%
% 이 절은 비디오를 얻는 대안 방법에 관한 것으로, 성능이 훨씬 높고 유연할 수 있지만
% Linux에서만 동작합니다. 이번 릴리스 기준으로 IPWebcam과 함께 테스트되지는 않았습니다!
%
% Linux에서의 우아한 해결책은 다음 GitHub 프로젝트를 참고하세요:
%
% https://github.com/bluezio/ipwebcam-gst
%
% 더 많은 배경 정보:
%
% 새로운 GStreamer-1 비디오 백엔드와 함께 사용하기 위한 Linux의 루프백 설정:
%
% 이 특정 구성은 적어도 Ubuntu 14.04 LTS와 Sony PAL-DV firewire 카메라에서
% 동작하는 것으로 확인되었습니다. 설정 단계를 따르면, 우리의 표준 VideoCaptureDemo,
% VideoRecordingDemo 같은 데모들이 DV 카메라에 대한 특별한 구성이나 처리 없이
% 동작했습니다.
%
% 여기서는 Video4Linux2 루프백 커널 모듈을 설치해야 합니다. 그러면 가상 비디오 소스를
% 만들 수 있고, Psychtoolbox는 이 소스에서 라이브 비디오를 읽거나 캡처·처리·기록할 수
% 있습니다. 그런 다음 외부 애플리케이션이 비디오를 이 가상 소스로 공급합니다.
% 이어서 외부 명령줄 DV 캡처 세션을 비디오 소스로 연결하면 됩니다.
%
% 1. 패키지 "v4l2loopback-dkms"를 설치해 커널 모듈을 설치하고 로드합니다.
%    Ubuntu 14.04-LTS 이상 배포판에서 "sudo apt-get install v4l2loopback-dkms"이면
%    충분할 것입니다. 이 패키지는 Debian이나 다른 Debian/Ubuntu 파생 배포판에도
%    아마 있을 것입니다. 아니면 프로젝트 홈페이지에서 최신 버전을 받아 소스 코드로
%    직접 컴파일·설치할 수 있습니다:
%    https://github.com/umlaeute/v4l2loopback
%
% 2. 처음 사용할 때 "sudo modprobe v4l2loopback"이 필요할 수도 있고 아닐 수도 있습니다.
%
% 3. 그다음 터미널 창에서 GStreamer 비디오 캡처 파이프라인을 실행해 DV 카메라에
%    연결하고, 라이브 비디오를 캡처해 가상 비디오 루프백 장치로 공급합니다.
%    예시 실행 명령은 다음과 같습니다:
%
%    gst-launch dv1394src ! dvdemux ! dvdec ! v4l2sink device=/dev/video0
%
%    이렇게 하면 첫 번째로 연결된 DV 카메라의 라이브 비디오가 /dev/video0에서
%    사용 가능해집니다. 더 자세한 설명은
%    https://github.com/umlaeute/v4l2loopback/wiki 를 참고하세요.
%
%    GStreamer-1에서 이 방식이 동작하지 않으면 이미 설치된 GStreamer-1에 더해
%    예전 GStreamer-0.10을 설치하고, gst-launch 대신 gst-launch-0.10 명령으로
%    구버전 구현을 선택해야 할 수도 있습니다.
%
% 4. 이제 Psychtoolbox 비디오 캡처 함수는 "Dummy video device 0000" 같은 이름 또는
%    직접 정의한 이름의 새 가상 비디오 캡처 장치를 보고 사용할 수 있어야 합니다.
%    Psychtoolbox는 그 장치, 즉 DV 비디오 카메라에서 비디오를 캡처하거나 기록할 수
%    있어야 합니다.
%
%    v4l2loopback의 Wiki에는 여러 DV 비디오 카메라에서 캡처하는 등의 더 복잡한
%    설정이 설명되어 있습니다.
%

% History:
% 07-Sep-2016  mk  Derived from VideoDVCamCaptureDemo.
% 10-Apr-2017  mk  Add example of screencasting from a local Linux X11 desktop.

PsychDefaultSetup(2);

if nargin < 1 || isempty(videourl)
    videourl = 'http://192.168.178.22:8080/videofeed'
end

if nargin < 2 || isempty(fullscreen)
    fullscreen = 0;
end

if nargin < 3 || isempty(fullsize)
    fullsize = 1;
end

if nargin < 4
    moviename = [];
end

screenid=max(Screen('Screens'));

try
    PsychImaging('PrepareConfiguration');
    PsychImaging('AddTask','General','UseVirtualFramebuffer');
    if fullscreen < 1
        win = PsychImaging('OpenWindow', screenid, 0, [0 0 800 600]);
    else
        win = PsychImaging('OpenWindow', screenid, 0);
    end

    % 처음에 빈 화면으로 플립합니다:
    Screen('Flip',win);

    % 정보 텍스트의 글자 크기를 24픽셀로 설정합니다:
    Screen('TextSize', win, 24);

    if ischar(videourl)
        % 웹 IP 카메라 비디오피드의 URL:
        capturebinspec = sprintf('souphttpsrc location="%s" do-timestamp=true is-live=true ! multipartdemux ! jpegdec ! videoconvert name=ptbdvsource', videourl);
    else
        % 1 - 플래그: 로컬 루프백 비디오 소스에서 비디오를 가져옵니다:
        capturebinspec = 'tcpclientsrc port=8554 host=localhost ! h264parse ! avdec_h264 name=ptbdvsource';
    end

    % capturebinspec을 비디오 소스로 사용할 gst-launch 스타일 캡처 bin 명세로 지정합니다:
    Screen('SetVideoCaptureParameter', -1, sprintf('SetNextCaptureBinSpec=%s', capturebinspec));

    % 특수 deviceId -9를 통해 Screen()에 이 명세 문자열을 사용하라고 알립니다:
    deviceId = -9;

    % Android 앱의 기본 설정에서는 depth 형식 6(YUV)만 동작하는 것 같습니다:
    depth = 6;
    recordingflags = 0;

    % ROI는 자동으로 검출됩니다:
    roi = [];

    % 카메라 열기: GStreamer만 현재 이런 카메라를 지원하므로 항상 GStreamer용 engineId 3을 사용합니다:
    grabber = Screen('OpenVideoCapture', win, deviceId, roi, depth, [], [], moviename, recordingflags, 3);

    % 이런 카메라는 고정 fps를 가지므로 여기서는 목표 fps를 설정하지 않습니다. 대신
    % "알아서 적절히 처리하라"는 'realmax' 조커를 사용합니다.
    Screen('StartVideoCapture', grabber, realmax, 1);

    dstRect = [];
    oldpts = 0;
    vcount = 0;
    scount = 0;
    t=GetSecs;

    % 최대 600초 동안 또는 키를 누를 때까지 실행합니다:
    while (GetSecs - t) < 600
        if KbCheck(-1)
            break;
        end

        [tex, pts, nrdropped, intensity] = Screen('GetCapturedImage', win, grabber, 0); %#ok<ASGLU,NASGU>
        % fprintf('tex = %i  pts = %f nrdropped = %i\n', tex, pts, nrdropped);

        if tex > 0
            % 필요하면 변환(transformation)을 처음 한 번 설정합니다:
            if fullsize && (vcount == 0)
                texrect = Screen('Rect', tex);
                winrect = Screen('Rect', win);
                sf = min([RectWidth(winrect) / RectWidth(texrect), RectHeight(winrect) / RectHeight(texrect)]);
                dstRect = CenterRect(ScaleRect(texrect, sf, sf) , winrect);
                fprintf('Video image size is %i x %i pixels.\n', RectWidth(texrect), RectHeight(texrect));
            end

            % texinfo = Screen('Getwindowinfo', tex)
            % outintens = intensity

            % 프레임그래버(frame grabber)에서 새 텍스처를 그립니다.
            Screen('DrawTexture', win, tex, [], dstRect);

            % pts를 출력합니다:
            Screen('DrawText', win, sprintf('%.4f', pts - t), 0, 20, 255);
            if vcount > 0
                % 델타를 계산합니다:
                delta = (pts - oldpts) * 1000;
                oldpts = pts;
                Screen('DrawText', win, sprintf('%.4f', delta), 0, 40, 255);
            end

            % 화면에 표시합니다.
            Screen('Close', tex);
            vcount = vcount + 1;
        end

        Screen('FillRect', win, 1, [0 0 mod(scount, RectWidth(winrect)), 10]);
        Screen('Flip', win, [], 1);
        scount = scount + 1;
    end

    telapsed = GetSecs - t %#ok<NOPRT>

    Screen('StopVideoCapture', grabber);
    Screen('CloseVideoCapture', grabber);

    sca;
    avgvfps = vcount / telapsed;
    avgsfps = scount / telapsed;
    fprintf('Average fps video feed: %f , stimulation %f\n', avgvfps, avgsfps);
catch %#ok<CTCH>
    sca;
end
