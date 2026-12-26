# VideoDVCamCaptureDemo — DV 소비자 카메라 캡처 데모

- 원문: https://psychtoolbox.org/docs/VideoDVCamCaptureDemo
- 확인 날짜: 2026-12-26
- 번역 범위: 핵심 발췌

`VideoDVCamCaptureDemo([fullscreen=0][, fullsize=0][, roi][, depth][,deviceId=0][, moviename])`

DV 소비자 카메라와 함께 내장 비디오 캡처 엔진을 단순하게 사용하는 방법을 보여 줘요.

참고: 2014년 10월 기준으로 DV 비디오 카메라 캡처는 MS-Windows에서 전혀 테스트되지 않았어요. GStreamer-1이 현재 MS-Windows용 비디오 캡처 플러그인을 함께 제공하지 않기 때문이에요. Apple OSX 10.9.5 Mavericks와 새 GStreamer-1 비디오 캡처 엔진에서는 Psychtoolbox로도, GStreamer 명령줄 도구로도, 다른 독립 오픈소스 비디오 캡처 애플리케이션으로도 DV 비디오 캡처가 동작하지 않았어요. Apple의 Facetime 앱만 DV 카메라에서 간신히 쓸 만한 비디오 스트림을 얻었어요. Linux에서 이 데모를 테스트한 결과는 엇갈렸어요. 다만 Linux에서는 카메라를 일반 비디오 소스로 노출해 새 백엔드로 어느 정도 안정적으로 동작하게 하는 약간 해키한 방법이 있어, 이 데모 같은 특수 처리 없이 모든 일반 비디오 캡처·기록·처리 데모를 DV 캡처에 쓸 수 있어요.

`VideoDVCamCaptureDemo`는 연결된 지원 DV firewire 소비자 카메라 중 첫째를 초기화한 뒤 Psychtoolbox 창에 그 비디오 이미지를 보여 줘요. ESCape 키를 누르면 데모가 끝나요.

선택 인자예요. `fullscreen`을 0이 아닌 값으로 설정하면 이미지를 전체 화면 창에 표시하고, 그렇지 않으면 일반 GUI 창을 써요. `fullsize`를 1로 설정하면 원래 종횡비를 유지하면서 카메라 이미지를 전체 화면 해상도로 확대해 표시 영역을 최대한 채워요. `roi`는 PAL-DV 카메라면 [0 0 720 576], NTSC-DV 카메라면 [0 0 720 480]으로 설정해요. 생략하면 기본값은 PAL이에요. `depth`의 의미는 원문에 설명이 없어 미확인이에요. `deviceId`는 비디오 캡처 장치 인덱스이고 기본값은 시스템 기본값이에요. 여기에 gst-launch 스타일 문자열을 지정해 비디오 소스를 정의할 수도 있고, 특수 문자열 `deviceId = 'X'`로 설정하면 각 운영체제에 맞는 내장 spec 문자열을 써요. `moviename`은 비디오를 기록할 대상 무비 파일 이름을 고르는 이름 문자열이에요. 기본값은 없음, 즉 비디오 기록을 하지 않아요.

이 데모로는 소비자 DV 카메라가 아닌 특수 비디오 소스, 즉 맞춤 제작 GStreamer 비디오 소스 bin이 필요한 소스의 비디오 캡처도 테스트할 수 있어요. bin spec 문자열과 다른 파라미터를 데모 파라미터로 지정해 이런 설정을 테스트해요. 예를 들어 H264로 인코딩돼 TCP-IP 프로토콜로 네트워크 전송되는 비디오 스트림을 캡처하는 호출이 원문에 있어요. 이는 localhost 8554 포트에서 TCP 스트림을 받아 H264를 색 형식 6(YUV-I420)으로, 320 x 240 픽셀 비디오 프레임으로 디코딩해요. 테스트용 GStreamer 명령줄과, 로봇에 붙은 IP 카메라가 H264 비디오를 네트워크로 스트리밍하는 응용 사례(포럼 메시지 #18807)도 원문에 있어요.

Linux 루프백 설정: 이 구성은 Ubuntu 14.04 LTS와 Sony PAL-DV firewire 카메라에서 최소한 동작하는 것으로 나타났어요. Video4Linux2 루프백 커널 모듈(v4l2loopback-dkms 패키지)을 설치하면 Psychtoolbox가 라이브 비디오를 읽고 캡처하고 처리·기록할 수 있는 가상 비디오 소스를 만들 수 있어요. 외부 애플리케이션이 그 가상 소스에 비디오를 공급하고, 명령줄 DV 캡처 세션을 비디오 소스로 연결해요. 예시 실행 줄은 `gst-launch dv1394src ! dvdemux ! dvdec ! v4l2sink device=/dev/video0`이에요. GStreamer-1로 안 되면 GStreamer-0.10을 추가로 설치해 gst-launch-0.10 명령을 써야 할 수 있어요. 그러면 Psychtoolbox 비디오 캡처 함수가 "Dummy video device 0000" 같은 이름의 새 가상 비디오 캡처 장치를 보고하고 사용할 수 있어야 해요.

파일 위치는 `Psychtoolbox/PsychDemos/VideoDVCamCaptureDemo.m`이에요.

[역주] 원문의 "useable", "ie." 표기와 호출 구문의 쉼표 앞 공백 없음은 오타·표기로 보여요.
