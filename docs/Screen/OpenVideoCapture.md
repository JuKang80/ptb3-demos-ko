# Screen('OpenVideoCapture') — 비디오 캡처 장치 열기

> 📘 원문 번역본: [Screen('OpenVideoCapture') — 원문 충실 번역](../../docs-full-ko/Screen/OpenVideoCapture.md)

카메라 등 비디오 캡처 장치 `deviceIndex`를 온스크린 창 `windowPtr`에서 캡처·녹화할 수 있도록 열고 캡처 핸들 `videoPtr`을 반환합니다.

## 자주 쓰는 예시

```matlab
videoPtr = Screen('OpenVideoCapture', window, 0, [0 0 640 480]);                     % 기본 카메라 640x480 해상도 캡처
videoPtr = Screen('OpenVideoCapture', window, 0, [], [], [], [], 'capture.mov', 2);  % 비디오+오디오 동시 녹화
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtr` | 캡처 영상을 표시할 온스크린 창 핸들 | 생략 불가 |
| `deviceIndex` | 캡처 장치 인덱스 (`0` 이상 일반 장치, 음수 숨겨진 장치, `-9` 사용자 `gst-launch` 파이프라인) | `0` (첫 번째 장치) |
| `roirectangle` | `[0 0 width height]`는 캡처 해상도 요청, `[left top right bottom]`은 최대 해상도에서 영역 크롭 | 장치 최대 크기 |
| `pixeldepth` | 캡처 텍스처 형식 (`1`: 휘도, `2`: LA, `3`: RGB, `4`: RGBA, `5`: YCBCR, `6`: I420) | 장치 기본 형식 |
| `numbuffers` | 내부 비디오 버퍼 개수 | 하드웨어별 최적값 |
| `allowfallback` | `1`이면 고성능 모드 불가 시 저효율 폴백 경로 허용 | `1` |
| `targetmoviename` | 디스크 녹화용 동영상 파일명(`:CodecType=xxx` 확장 가능) 또는 숨겨진 장치 이름/ID | 녹화 안 함 |
| `recordingflags` | 녹화·캡처 제어 비트 플래그 (`2`: 오디오 포함, `4`: 디스크 전용, `16`: 백그라운드 스레드, `64`: 엔진 기준 시각, `128`/`256`/`8192`: `videorate` 제어, `512`/`1024`: ROI 적용 대상, `2048`: 셰이더용 즉시 변환, `4096`: filter-caps 최적화) | `0` (비디오만 녹화) |
| `captureEngineType` | `1`: Firewire/USB3 IIDC 머신비전(`libdc1394-V2`, 오디오 미지원), `3`: GStreamer(전 OS·오디오 지원) | 전역 설정 → GStreamer |
| `bitdepth` | 채널당 색상·휘도 비트 해상도 (`8` 미만은 `8 bpc`로 올림) | `8` (`8 bpc`) |

## 주의할 점

- `recordingflags = 1`(RAM 선녹화 후 저장)은 원인 불명의 멈춤(hang)과 충돌을 일으킬 수 있어 사용하지 않습니다. 또한 `recordingflags = 128`은 타임스탬프를 인위적으로 보정하므로 실제 캡처 시각이 중요한 순수 라이브 캡처에서는 신중히 선택합니다.
- `bitdepth > 8`을 요청하면 비디오 버스 대역폭이 2배, 프레임당 메모리 사용량이 2~4배 증가합니다.
- `roirectangle`은 기본적으로 `Screen('GetCapturedImage')` 라이브 영상에만 적용되며 녹화 파일에는 적용되지 않습니다(`recordingflags`의 `512`·`1024`로 변경 가능). 장치 목록 조회는 `Screen('VideoCaptureDevices')`, 녹화 세부 옵션은 `help VideoRecording`을 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-OpenVideoCapture](https://psychtoolbox.org/docs/Screen-OpenVideoCapture) · 확인: 2026-12-24 · 관련: [CloseVideoCapture](CloseVideoCapture.md), [StartVideoCapture](StartVideoCapture.md), [StopVideoCapture](StopVideoCapture.md), [GetCapturedImage](GetCapturedImage.md), [VideoCaptureDevices](VideoCaptureDevices.md), [SetVideoCaptureParameter](SetVideoCaptureParameter.md)</sub>
