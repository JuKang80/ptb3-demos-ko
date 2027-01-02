# VideoIPWebcamCaptureDemo — Android IPWebcam·로컬 루프백 캡처 데모

> 📘 원문 번역본: [VideoIPWebcamCaptureDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/VideoIPWebcamCaptureDemo.md)

Android IPWebcam 앱의 네트워크 스트림이나 로컬 GStreamer 스크린캐스트 루프백 소스를 내장 비디오 캡처 엔진으로 받아 Psychtoolbox 창에 표시·기록하는 데모입니다. `ESC` 키로 종료합니다.

## 자주 쓰는 예시

```matlab
VideoIPWebcamCaptureDemo;                                      % 기본 IPWebcam URL로 연결
videoUrl = 'http://192.168.0.15:8080/videofeed';
VideoIPWebcamCaptureDemo(videoUrl, 0, 1, 'ipcam_record.mov');  % 지정 URL 캡처 및 녹화
VideoIPWebcamCaptureDemo(1, 0, 1);                             % 로컬 포트 8554 루프백 수신
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `videourl` | Android IPWebcam 스트림 URL 문자열, 또는 로컬 포트 `8554` 루프백 수신용 `1` | `'http://192.168.178.22:8080/videofeed'` |
| `fullscreen` | `0`이 아니면 전체 화면 창, `0`이면 일반 GUI 창 사용 | `0` |
| `fullsize` | `1`이면 원래 종횡비를 유지하며 전체 화면 해상도로 확대 | `1` |
| `moviename` | 영상을 기록할 출력 무비 파일 이름 | 없음 (기록 안 함) |

## 주의할 점

- `videourl = 1`을 사용하면 로컬 포트 `8554`로 송출 중인 GStreamer TCP H.264 스크린캐스트(예: Linux `ximagesrc` 또는 Windows `gdiscreencapsrc` -> `x264enc tune="zerolatency"` -> `tcpserversink port=8554`)에서 영상을 가져옵니다.
- Ubuntu Linux에서 테스트되었으며, 필요한 GStreamer 플러그인이 설치되어 있다면 macOS·Windows에서도 동작할 수 있습니다. Linux에서 더 높은 성능과 유연성이 필요하면 `v4l2loopback` 또는 `ipwebcam-gst` 가상 장치 구성을 고려합니다.
- 비디오 기록 관련 상세 옵션은 `help VideoRecording`을 참고합니다. 파일 위치는 `Psychtoolbox/PsychDemos/VideoIPWebcamCaptureDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/VideoIPWebcamCaptureDemo](https://psychtoolbox.org/docs/VideoIPWebcamCaptureDemo) · 확인: 2026-12-26 · 관련: [VideoCaptureDemo](VideoCaptureDemo.md), [VideoDVCamCaptureDemo](VideoDVCamCaptureDemo.md), [VideoRecordingDemo](VideoRecordingDemo.md)</sub>
