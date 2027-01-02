# VideoIPWebcamCaptureDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/VideoIPWebcamCaptureDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [VideoIPWebcamCaptureDemo — Android IPWebcam·로컬 루프백 캡처 데모](../../docs/PsychDemos/VideoIPWebcamCaptureDemo.md)

---

##### > Psychtoolbox > PsychDemos

Android IPWebcam 앱 또는 로컬 비디오 루프백 소스(예: GStreamer 스크린캐스트)와 함께 내장 비디오 캡처 엔진을 사용하는 방법을 시연합니다.

```matlab
VideoIPWebcamCaptureDemo([videourl='http://192.168.178.22:8080/videofeed'][fullscreen=0][, fullsize=1][, moviename])
```

`'videourl'`을 생략하거나 URL을 지정하면 `VideoIPWebcamCaptureDemo`는 Google Play 스토어에서 제공되는 Android IPWebcam 애플리케이션으로 Android 기기에서 스트리밍하는 IP 웹 비디오 스트림에 연결합니다:

https://play.google.com/store/apps/details?id=com.pas.webcam&hl=en

그런 다음 해당 비디오 스트림을 Psychtoolbox 윈도우에 표시합니다.

`ESCape` 키를 누르면 데모가 종료됩니다.

이 데모는 Ubuntu Linux 14.04.5-LTS에서 성공적으로 테스트되었지만, 설치된 GStreamer 프레임워크가 필요한 플러그인을 제공한다면 OSX와 Windows에서도 작동할 가능성이 높습니다.

`videourl`로 값 `1`을 제공하면 `VideoIPWebcamCaptureDemo`는 포트 8554에서 실행 중인 로컬 비디오 소스로부터 비디오를 가져오려고 시도합니다. 예를 들어 Linux에서는 터미널 창에서 다음 명령을 사용하여 데스크톱을 640x480 픽셀 해상도와 목표 프레임률 30 fps로 스케일링해 포트 8554로 스크린캐스트할 수 있습니다:

```sh
gst-launch-1.0 ximagesrc xname="Psychophysics Toolbox - Yahoo Groups - Mozilla Firefox" use-damage=0 ! video/x-raw,framerate=30/1 ! videoscale method=0 ! video/x-raw,width=640,height=480 ! videoconvert ! x264enc tune="zerolatency" threads=1 ! video/x-h264,stream-format=byte-stream ! tcpserversink port=8554
```

이 구체적인 예제는 제목이 `"Psychophysics Toolbox - Yahoo Groups - Mozilla Firefox"`인 Mozilla Firefox 창만 캡처합니다.

### 다음 유사한 명령줄로 MS-Windows에서도 스크린캐스트를 구현할 수 있으나, 아직 테스트되지 않았습니다:

```sh
gst-launch-1.0 gdiscreencapsrc ! video/x-raw,framerate=30/1 ! videoscale method=0 ! video/x-raw,width=640,height=480 ! videoconvert ! x264enc tune="zerolatency" threads=1 ! video/x-h264,stream-format=byte-stream ! tcpserversink port=8554
```

### 선택적 매개변수 (Optional parameters):

- `'videourl'`: 설정하지 않으면 기본값은 `'http://192.168.178.22:8080/videofeed'`입니다.
  IP 웹캠의 URL 대신 값 `1`을 전달하면 위에서 보여 준 것처럼 스크린캐스트용 로컬 비디오 루프백을 사용할 수 있습니다.
- `'fullscreen'`: 0이 아닌 값으로 설정하면 평소처럼 전체 화면 윈도우에 이미지를 표시하고, 그렇지 않으면 일반 GUI 윈도우를 사용합니다.
- `'fullsize'`: `1`로 설정하면 카메라 이미지를 전체 화면 해상도로 확대합니다. 즉 원본 종횡비(aspect ratio)를 유지하면서 디스플레이 영역을 최대한 채웁니다.
- `'moviename'`: 비디오를 녹화할 대상 동영상 파일의 파일 이름을 선택하는 문자열입니다. 기본값은 없음, 즉 비디오 녹화를 하지 않습니다. 비디오 녹화에 대한 자세한 정보는 `'help VideoRecording'`을 참고하십시오.

이러한 맞춤 설정의 활용 사례 하나는 Psychtoolbox 포럼의 메시지 #20942가 포함된 토론 스레드에서 볼 수 있습니다.

이 섹션은 비디오를 가져오는 대안적 방법을 설명합니다. 이 방법은 훨씬 더 높은 성능과 유연성을 제공할 수 있지만 Linux에서만 작동합니다. 이번 릴리스 기준으로는 아직 IPWebcam과 함께 테스트되지 않았습니다!

### Linux에서의 깔끔한 해결책은 다음 GitHub 프로젝트를 참고하십시오:

https://github.com/bluezio/ipwebcam-gst

### 추가 배경 정보 (More background information):

### 새 GStreamer-1 비디오 백엔드용 Linux 루프백 설정 (Loopback setup on Linux for use with new GStreamer-1 video backend):

이 특정 구성은 최소한 Ubuntu 14.04 LTS와 Sony PAL-DV FireWire 카메라 환경에서 작동함이 확인되었습니다. 설정 단계를 따르고 나면 표준 `VideoCaptureDemo`, `VideoRecordingDemo` 등의 데모가 DV 카메라에 대한 별도 설정이나 특수 처리 없이 작동했습니다.

여기서는 Video4Linux2 루프백 커널 모듈(loopback kernel module)을 설치해야 합니다. 이 모듈을 사용하면 Psychtoolbox가 실시간 비디오를 읽기/캡처/처리/녹화할 수 있는 가상 비디오 소스를 생성할 수 있습니다. 그런 다음 외부 애플리케이션이 이 가상 소스로 비디오를 공급할 수 있습니다. 이때 외부 명령줄 DV 캡처 세션을 비디오 소스로 연결합니다.

- 커널 모듈을 설치하고 로드하기 위해 `"v4l2loopback-dkms"` 패키지를 설치합니다. Ubuntu 14.04-LTS 및 이후 배포판에서는 `"sudo apt-get install v4l2loopback-dkms"`로 해결됩니다. 이 패키지는 Debian 및 기타 Debian/Ubuntu 파생 배포판에서도 제공될 것입니다. 또는 프로젝트 홈페이지에서 최신 버전을 받아 소스 코드에서 컴파일하여 설치할 수 있습니다:
  https://github.com/umlaeute/v4l2loopback
- 처음 사용할 때는 `"sudo modprobe v4l2loopback"` 실행이 필요할 수도 있고 필요 없을 수도 있습니다.
- 그런 다음 터미널 창에서 실행한 GStreamer 비디오 캡처 파이프라인을 사용해 DV 카메라에 연결하고 실시간 비디오를 캡처해 가상 비디오 루프백 장치로 공급합니다. 실행 명령 예시는 다음과 같습니다:
  ```sh
  gst-launch dv1394src ! dvdemux ! dvdec ! v4l2sink device=/dev/video0
  ```
  이렇게 하면 첫 번째로 연결된 DV 카메라의 실시간 비디오가 `/dev/video0`에서 사용 가능해집니다. 더 자세한 안내는 https://github.com/umlaeute/v4l2loopback/wiki 를 참고하십시오.
  GStreamer-1에서 작동하지 않는 경우, 이미 설치된 GStreamer-1에 더해 구버전 GStreamer-0.10을 추가로 설치하고 `gst-launch` 명령 대신 `gst-launch-0.10` 명령을 사용하여 구 구현을 선택해야 할 수 있습니다.
- 이제 Psychtoolbox 비디오 캡처 함수들이 `"Dummy video device 0000"` 또는 사용자가 정의한 이름의 새 가상 비디오 캡처 장치를 보고하고 사용할 수 있게 됩니다. Psychtoolbox는 그 장치, 즉 사용자의 DV 비디오 카메라로부터 비디오를 캡처하거나 녹화할 수 있습니다.
  여러 대의 DV 비디오 카메라에서 캡처하는 등 더 정교한 구성은 `v4l2loopback` 위키에 설명되어 있습니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/VideoIPWebcamCaptureDemo.m`
