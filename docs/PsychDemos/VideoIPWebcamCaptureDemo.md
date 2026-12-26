# VideoIPWebcamCaptureDemo — Android IPWebcam·로컬 루프백 비디오 캡처 데모

- 원문: https://psychtoolbox.org/docs/VideoIPWebcamCaptureDemo
- 확인 날짜: 2026-12-26
- 번역 범위: 전문 (명령줄 예시 포함, 설명으로 재구성)

Android IPWebcam 앱이나, GStreamer 스크린캐스트 같은 로컬 비디오 루프백 소스와 함께 내장 비디오 캡처 엔진을 쓰는 법을 보여 줘요.

`VideoIPWebcamCaptureDemo([videourl='http://192.168.178.22:8080/videofeed'][fullscreen=0][, fullsize=1][, moviename])`

[역주] 원문 호출 구문의 `[fullscreen=0]` 앞에는 쉼표가 없어요.

`videourl`을 빼거나 URL을 주면 Android IPWebcam 애플리케이션이 Android 장치에서 스트리밍하는 IP 웹 비디오 스트림에 연결해요. 앱은 Google Play Store에서 받을 수 있어요: https://play.google.com/store/apps/details?id=com.pas.webcam&hl=en

그다음 비디오 스트림을 Psychtoolbox 창에 보여 줘요. ESCape 키를 누르면 데모가 끝나요.

이 데모는 Ubuntu Linux 14.04.5-LTS에서 성공적으로 테스트됐지만, 설치된 GStreamer 프레임워크가 필요한 플러그인을 제공하면 OSX와 Windows에서도 동작할 거예요.

`videourl`로 값 1을 주면 포트 8554에서 실행 중인 로컬 비디오 소스에서 비디오를 가져오려 해요. 예를 들어 Linux에서는 터미널 창에서 다음 명령으로 데스크톱을 포트 8554로 스크린캐스트할 수 있어요. 해상도는 640x480 픽셀로 조정되고 목표 프레임 속도는 30 fps예요.

```text
gst-launch-1.0 ximagesrc xname="Psychophysics Toolbox - Yahoo Groups - Mozilla Firefox" use-damage=0 ! video/x-raw,framerate=30/1 ! videoscale method=0 ! video/x-raw,width=640,height=480 ! videoconvert ! x264enc tune="zerolatency" threads=1 ! video/x-h264,stream-format=byte-stream ! tcpserversink port=8554
```

이 특정 예시는 제목이 "Psychophysics Toolbox - Yahoo Groups - Mozilla Firefox"인 Mozilla firefox 창에서만 캡처해요.

다음과 비슷한 줄로 MS-Windows에서 스크린캐스팅을 할 수도 있지만, 테스트되지는 않았어요.

```text
gst-launch-1.0 gdiscreencapsrc ! video/x-raw,framerate=30/1 ! videoscale method=0 ! video/x-raw,width=640,height=480 ! videoconvert ! x264enc tune="zerolatency" threads=1 ! video/x-h264,stream-format=byte-stream ! tcpserversink port=8554
```

## 선택 파라미터

- `videourl`: 설정하지 않으면 기본값은 `'http://192.168.178.22:8080/videofeed'`예요. IP Webcam의 URL 대신 값 1을 넘겨 위와 같은 로컬 비디오 루프백(예: 스크린캐스트)을 받을 수도 있어요.
- `fullscreen`: 0이 아닌 값으로 설정하면 이미지를 평소대로 전체 화면 창에 표시하고, 그렇지 않으면 일반 GUI 창을 써요.
- `fullsize`: 1로 설정하면 카메라 이미지를 전체 화면 해상도로 확대해요. 즉 원래 종횡비를 유지하면서 디스플레이 영역을 최대한 채워요.
- `moviename`: 비디오를 기록할 대상 무비 파일의 파일 이름 선택용 이름 문자열이에요. 기본값은 없음, 즉 비디오 기록을 하지 않아요. 비디오 기록에 대한 자세한 정보는 `help VideoRecording`을 보세요.

이런 맞춤 설정의 응용 하나는 Psychtoolbox 포럼의 메시지 #20942가 든 토론 스레드에서 볼 수 있어요.

이 절은 비디오를 얻는 대안적인 방법을 가리켜요. 훨씬 높은 성능과 유연성을 가질 수 있지만 Linux에서만 동작해요. 이 릴리스 기준 IPWebcam으로는 테스트되지 않았어요.

Linux의 우아한 해결책은 다음 GitHub 프로젝트를 보세요: https://github.com/bluezio/ipwebcam-gst

## 배경 정보

### 새 GStreamer-1 비디오 백엔드와 함께 쓰기 위한 Linux 루프백 설정

이 특정 구성은 Sony PAL-DV firewire 카메라와 함께 Ubuntu 14.04 LTS에서 적어도 동작하는 것으로 나타났어요. 설정 단계를 따른 뒤에는 표준 VideoCaptureDemo, VideoRecordingDemo 같은 데모가 DV 카메라에 대한 특별한 구성이나 처리 없이 동작했어요.

여기서는 Video4Linux2 루프백 커널 모듈을 설치해야 해요. 이를 통해 가상 비디오 소스를 만들 수 있고, Psychtoolbox는 거기서 라이브 비디오를 읽고 캡처하고 처리하고 기록할 수 있어요. 그다음 외부 애플리케이션이 그 가상 소스에 비디오를 공급할 수 있어요. 외부 명령줄 DV 캡처 세션을 비디오 소스로 붙이는 거예요.

1. "v4l2loopback-dkms" 패키지를 설치해 커널 모듈을 설치하고 로드하세요. Ubuntu 14.04-LTS와 이후 배포판에서는 `sudo apt-get install v4l2loopback-dkms`면 될 거예요. 이 패키지는 Debian, 다른 Debian/Ubuntu 파생 배포판 등에도 아마 있어요. 또는 프로젝트 홈페이지 https://github.com/umlaeute/v4l2loopback 에서 최신 버전을 받아 소스에서 컴파일해 설치하세요.
2. 처음 쓸 때 `sudo modprobe v4l2loopback`가 필요할 수도, 필요하지 않을 수도 있어요.
3. 그다음 터미널 창에서 실행한 GStreamer 비디오 캡처 파이프라인으로 DV 카메라에 연결하고, 라이브 비디오를 캡처해 가상 비디오 루프백 장치에 공급하세요. 실행 줄 예시는 다음과 같아요.

```text
gst-launch dv1394src ! dvdemux ! dvdec ! v4l2sink device=/dev/video0
```

이는 연결된 첫 DV 카메라의 라이브 비디오를 /dev/video0에서 쓸 수 있게 해요. 자세한 지침은 https://github.com/umlaeute/v4l2loopback/wiki 를 보세요.

GStreamer-1로 동작하지 않으면, 이미 설치된 GStreamer-1에 더해 오래된 GStreamer-0.10을 추가로 설치하고, gst-launch 명령 대신 gst-launch-0.10 명령을 써서 오래된 구현을 골라야 할 수 있어요.

4. 이제 Psychtoolbox 비디오 캡처 함수는 "Dummy video device 0000" 같은 이름이나 사용자가 정의한 이름의 새 가상 비디오 캡처 장치를 보고하고 쓸 수 있어야 해요. Psychtoolbox는 그 장치, 즉 DV 비디오 카메라에서 비디오를 캡처하거나 기록할 수 있어야 해요.

v4l2loopback의 Wiki에는 여러 DV 카메라에서 캡처하는 것 같은 더 정교한 설정도 설명돼 있어요.

파일 위치는 `Psychtoolbox/PsychDemos/VideoIPWebcamCaptureDemo.m`이에요.

[역주] 원문의 "a IP", "cameras image", "none,ie.,", 소문자 "firefox"는 오타·표기로 보여요.
