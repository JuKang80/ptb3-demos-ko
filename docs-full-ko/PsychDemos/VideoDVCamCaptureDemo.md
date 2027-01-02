# VideoDVCamCaptureDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/VideoDVCamCaptureDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [VideoDVCamCaptureDemo — DV 소비자 카메라·맞춤 GStreamer 캡처 데모](../../docs/PsychDemos/VideoDVCamCaptureDemo.md)

---

##### > Psychtoolbox > PsychDemos

DV 소비자용 카메라에서 내장 비디오 캡처 엔진을 간단하게 사용하는 방법을 시연합니다.

```matlab
VideoDVCamCaptureDemo([fullscreen=0][, fullsize=0][, roi][, depth][,deviceId=0][, moviename])
```

참고(NOTE): 2014년 10월 기준으로 GStreamer-1에는 현재 MS-Windows용 비디오 캡처 플러그인이 포함되어 있지 않으므로, MS-Windows에서는 DV 비디오 카메라 캡처가 전혀 테스트되지 않았습니다. Apple OSX 10.9.5 Mavericks와 새로운 GStreamer-1 비디오 캡처 엔진 조합에서는 Psychtoolbox뿐 아니라 GStreamer 명령줄 도구나 다른 독립 오픈소스 비디오 캡처 애플리케이션에서도 DV 캡처가 작동하지 않았습니다. Apple의 FaceTime 앱만이 DV 카메라에서 간신히 사용할 수 있는 비디오 스트림을 얻는 데 성공했습니다. Linux에서 이 특정 데모로 테스트한 결과는 엇갈렸습니다. 그러나 Linux에는 새 백엔드에서 비교적 안정적으로 작동하게 만드는 다소 편법적인(hacky) 방법이 있습니다. 카메라를 일반 비디오 소스로 노출하면 이 데모처럼 특별히 처리할 필요 없이 모든 일반 비디오 캡처/녹화/처리 데모를 DV 캡처에 사용할 수 있습니다. Linux에서 안정적인 DV 설정을 구성하는 자세한 방법은 아래 섹션을 읽어 보십시오.

`VideoDVCamCaptureDemo`는 연결되어 지원되는 첫 번째 DV FireWire 소비자용 카메라를 초기화한 뒤, 그 비디오 이미지를 Psychtoolbox 윈도우에 표시합니다. `ESCape` 키를 누르면 데모가 종료됩니다.

### 선택적 매개변수 (Optional parameters):

- `'fullscreen'`: 0이 아닌 값으로 설정하면 평소처럼 전체 화면 윈도우에 이미지를 표시하고, 그렇지 않으면 일반 GUI 윈도우를 사용합니다.
- `'fullsize'`: `1`로 설정하면 카메라 이미지를 전체 화면 해상도로 확대합니다. 즉 원본 종횡비(aspect ratio)를 유지하면서 디스플레이 영역을 최대한 채웁니다.
- `'roi'`: PAL-DV 카메라는 `[0 0 720 576]`, NTSC-DV 카메라는 `[0 0 720 480]`으로 설정합니다. 생략 시 기본값은 PAL입니다.
- `'deviceId'`: 비디오 캡처 장치의 장치 인덱스입니다. 기본값은 시스템 기본 장치입니다. 여기에 `gst-launch` 스타일 문자열을 지정해 비디오 소스를 정의할 수도 있습니다. 또는 특수 문자열 `deviceId = 'X'`를 설정하면 각 운영체제에 적합한 내장 스펙 문자열이 사용됩니다.
- `'moviename'`: 비디오를 녹화할 대상 동영상 파일의 파일 이름을 선택하는 문자열입니다. 기본값은 없음, 즉 비디오 녹화를 하지 않습니다.

`VideoDVCamCaptureDemo`를 사용하면 소비자용 DV 카메라 외의 특수한 비디오 소스, 즉 맞춤 제작한 GStreamer 비디오 소스 빈(bin)이 필요한 소스에서의 비디오 캡처도 테스트할 수 있습니다. 빈 스펙 문자열(bin spec-string)과 기타 매개변수를 이 데모의 매개변수로 지정하여 이러한 구성을 테스트합니다. 예를 들어 다음 호출은 H264 비디오로 인코딩되어 TCP-IP 프로토콜을 통해 네트워크로 전송되는 비디오 스트림(즉 TCP에 캡슐화된 H264 비디오 스트림)을 캡처하려고 시도합니다:

```matlab
VideoDVCamCaptureDemo([], [], [0 0 320 240], 6, 'tcpclientsrc port=8554 host=localhost ! h264parse ! avdec_h264 name=ptbdvsource');
```

이 호출은 `'localhost'`(로컬 머신)라는 이름의 머신 포트 8554에서 TCP 스트림을 수신합니다. 스트림은 H264에서 색상 형식 `6`(YUV-I420), 프레임 크기 320 x 240 픽셀로 디코딩됩니다. 테스트 목적으로 터미널 창에 다음 GStreamer 명령줄을 입력하여 테스트 비디오 스트림을 생성하고 로컬 머신 `'localhost'`의 포트 8554에서 H264 인코딩 TCP-IP 스트림으로 송출한 뒤, 위와 같이 `VideoDVCamCaptureDemo`로 수신할 수 있습니다:

```sh
gst-launch-1.0 videotestsrc horizontal-speed=5 ! x264enc tune="zerolatency" threads=1 ! video/x-h264,stream-format=byte-stream ! tcpserversink port=8554
```

이러한 맞춤 설정의 활용 사례 하나는 Psychtoolbox 포럼의 메시지 #18807이 포함된 토론 스레드에서 볼 수 있습니다. 거기서는 로봇에 장착된 IP 카메라가 비디오 소스이며, Psychtoolbox를 실행하는 머신이 사용할 수 있도록 네트워크를 통해 H264 비디오를 스트리밍합니다.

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

- 원문 파일 경로: `Psychtoolbox/PsychDemos/VideoDVCamCaptureDemo.m`
