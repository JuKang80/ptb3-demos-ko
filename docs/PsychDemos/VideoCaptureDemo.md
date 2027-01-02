# VideoCaptureDemo — 내장 비디오 캡처 엔진 기본 데모

> 📘 원문 번역본: [VideoCaptureDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/VideoCaptureDemo.md)

내장 비디오 캡처 엔진으로 첫 번째 지원 카메라 영상을 Psychtoolbox 창에 실시간 표시하는 기본 데모입니다. 화면 왼쪽 위에 각 프레임의 타임코드와 프레임 간격을 표시하며 `ESC` 키로 종료합니다.

## 자주 쓰는 예시

```matlab
VideoCaptureDemo;                          % 기본 GUI 창으로 최대 프레임 속도 캡처
VideoCaptureDemo(1, 1);                    % 전체 화면 창에 종횡비 유지 확대 표시
captureRoi = [0 0 640 480];
VideoCaptureDemo(0, 0, captureRoi, 3, 30); % 640x480 RGB 30 fps 캡처
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `fullscreen` | `0`이 아니면 전체 화면 창, `0`이면 일반 GUI 창 사용 | `0` |
| `fullsize` | `1`이면 원래 종횡비를 유지하며 전체 화면 해상도로 확대 | `0` |
| `roi` | 캡처할 카메라 직사각형 영역(`[left top right bottom]`) | 카메라 전체 영역 |
| `depth` | 색상 채널 수(`1`: 그레이스케일, `3`: RGB, `4`: RGBA 등) | 장치 기본값 |
| `fps` | 목표 캡처 프레임 속도 | 해당 해상도·깊이 최대값(`realmax`) |
| `deviceId` | 비디오 캡처 장치 인덱스 | `0` (시스템 기본 장치) |
| `cameraname` | 장치 선택용 이름 문자열(`deviceId`가 음수이고 플러그인 지원 시 적용) | 없음 |
| `bpc` | 채널당 비트 깊이(`8` 또는 지원 카메라에서 최대 `16`) | `8` |

## 주의할 점

- Surface Pro 6 등 일부 Windows 10 내장 카메라는 `depth = 6`(YUV-I420)을 명시해야 동작하며, Linux에서 비표준 카메라가 GStreamer 오류(`source crop failed`, `negotiation error`)를 내면 실행 전 `setenv('GST_V4L2_USE_LIBV4L2', '1')`을 설정해 우회할 수 있습니다.
- `bpc = 16` 같은 고비트 깊이(HDR) 캡처는 주로 고급 FireWire 카메라와 DC1394 백엔드를 위한 설정이며, 일반 소비자용 카메라나 기본 GStreamer 백엔드에서는 정상 동작하지 않을 수 있습니다.
- 일부 카메라 드라이버는 특정 해상도 설정에서 오류가 나므로 `roi` 조정이 필요할 수 있습니다. 파일 위치는 `Psychtoolbox/PsychDemos/VideoCaptureDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/VideoCaptureDemo](https://psychtoolbox.org/docs/VideoCaptureDemo) · 확인: 2026-12-26 · 관련: [OpenVideoCapture](../Screen/OpenVideoCapture.md), [VideoDelayLoopMiniDemo](VideoDelayLoopMiniDemo.md), [VideoRecordingDemo](VideoRecordingDemo.md), [VideoOfflineCaptureDemo](VideoOfflineCaptureDemo.md)</sub>
