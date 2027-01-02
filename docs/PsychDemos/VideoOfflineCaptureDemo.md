# VideoOfflineCaptureDemo — 메모리 캡처 후 Texture 회수 데모

> 📘 원문 번역본: [VideoOfflineCaptureDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/VideoOfflineCaptureDemo.md)

내장 GStreamer 비디오 캡처 엔진으로 카메라 영상을 먼저 메모리에 기록한 뒤, 키 입력으로 녹화를 멈추면 저장된 모든 프레임을 Texture로 회수해 표시하는 데모입니다. 재생 중 아무 키나 누르면 종료합니다.

## 자주 쓰는 예시

```matlab
VideoOfflineCaptureDemo;                             % 기본 640x480 GUI 창으로 메모리 캡처 후 재생
captureRoi = [0 0 640 480];
VideoOfflineCaptureDemo(1, 1, captureRoi, 0);        % 전체 화면 확대 표시로 오프라인 캡처 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `fullscreen` | `0`이 아니면 전체 화면 창, `0`이면 일반 GUI 창 사용 | `0` |
| `fullsize` | `1`이면 원래 종횡비를 유지하며 전체 화면 해상도로 확대 | `0` |
| `roi` | 캡처할 카메라 직사각형 영역(`[left top right bottom]`) | `[0 0 640 480]` |
| `deviceId` | 비디오 캡처 장치 인덱스 | `0` (시스템 기본 장치) |

## 주의할 점

- 기본값으로 카메라가 지원하는 최대 프레임 속도를 요청하며, 각 이미지의 타임코드와 프레임 간격을 화면 왼쪽 위에 표시합니다.
- 일부 카메라는 드라이버 버그로 특정 해상도에서 정상 동작하지 않을 수 있으므로 `roi`를 카메라 지원 규격에 맞게 조정해야 합니다.
- 파일 위치는 `Psychtoolbox/PsychDemos/VideoOfflineCaptureDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/VideoOfflineCaptureDemo](https://psychtoolbox.org/docs/VideoOfflineCaptureDemo) · 확인: 2026-12-26 · 관련: [VideoCaptureDemo](VideoCaptureDemo.md), [VideoDelayLoopMiniDemo](VideoDelayLoopMiniDemo.md), [OpenVideoCapture](../Screen/OpenVideoCapture.md)</sub>
