# VideoDVCamCaptureDemo — DV 소비자 카메라·맞춤 GStreamer 캡처 데모

> 📘 원문 번역본: [VideoDVCamCaptureDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/VideoDVCamCaptureDemo.md)

소비자용 DV FireWire 카메라나 맞춤 GStreamer 소스 bin에서 영상을 캡처해 Psychtoolbox 창에 표시하고, 필요하면 무비 파일로 기록하는 데모입니다. `ESC` 키를 누르면 종료합니다.

## 자주 쓰는 예시

```matlab
VideoDVCamCaptureDemo;                              % 기본 PAL-DV 카메라 캡처
ntscRoi = [0 0 720 480];
VideoDVCamCaptureDemo(0, 1, ntscRoi, [], 'X');      % NTSC-DV, OS 내장 spec 문자열 사용
VideoDVCamCaptureDemo(0, 0, [], [], 0, 'dv_out.mov'); % 무비 파일로 함께 기록
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `fullscreen` | `0`이 아니면 전체 화면 창, `0`이면 일반 GUI 창 사용 | `0` |
| `fullsize` | `1`이면 원래 종횡비를 유지하며 전체 화면 해상도로 확대 | `0` |
| `roi` | 캡처 해상도 영역(PAL-DV: `[0 0 720 576]`, NTSC-DV: `[0 0 720 480]`) | `[0 0 720 576]` (PAL) |
| `depth` | 캡처 색상 채널 수 또는 픽셀 깊이(예: YUV-I420용 `6`) | 장치 기본값 |
| `deviceId` | 장치 인덱스, `gst-launch` 스타일 소스 문자열, 또는 OS별 내장 spec(`'X'`) | `0` (시스템 기본 장치) |
| `moviename` | 영상을 기록할 출력 무비 파일 이름 | 없음 (기록 안 함) |

## 주의할 점

- GStreamer-1 환경에서 Windows와 macOS(OS X 10.9.5 기준)는 DV 카메라 직접 캡처가 지원·동작하지 않으며, Linux에서도 직접 DV 캡처 결과는 환경에 따라 엇갈립니다.
- Linux에서는 `v4l2loopback-dkms` 커널 모듈로 가상 장치(`/dev/video0`)를 만들고 `gst-launch dv1394src ! dvdemux ! dvdec ! v4l2sink device=/dev/video0`(필요 시 `gst-launch-0.10`)으로 연결하면 일반 `VideoCaptureDemo`·`VideoRecordingDemo`에서도 안정적으로 DV 영상을 받을 수 있습니다.
- `deviceId`에 맞춤 GStreamer bin 문자열을 넣어 TCP-IP H.264 네트워크 스트림 등 특수 비디오 소스를 테스트할 수도 있습니다. 파일 위치는 `Psychtoolbox/PsychDemos/VideoDVCamCaptureDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/VideoDVCamCaptureDemo](https://psychtoolbox.org/docs/VideoDVCamCaptureDemo) · 확인: 2026-12-26 · 관련: [VideoCaptureDemo](VideoCaptureDemo.md), [VideoRecordingDemo](VideoRecordingDemo.md), [VideoIPWebcamCaptureDemo](VideoIPWebcamCaptureDemo.md), [OpenVideoCapture](../Screen/OpenVideoCapture.md)</sub>
