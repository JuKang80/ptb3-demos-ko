# VideoMultiCameraCaptureDemo — 다중 카메라 동시 캡처 데모

> 📘 원문 번역본: [VideoMultiCameraCaptureDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/VideoMultiCameraCaptureDemo.md)

컴퓨터에 연결된 여러 카메라에서 동시에 영상을 캡처해 각각의 Psychtoolbox 창에 표시하고, 필요하면 카메라별 무비 파일로 기록하는 데모입니다. `ESC` 키를 누르거나 10분이 지나면 종료합니다.

## 자주 쓰는 예시

```matlab
VideoMultiCameraCaptureDemo;                      % 연결된 모든 카메라를 자유 실행 모드로 캡처
deviceIds = [0 1];
VideoMultiCameraCaptureDemo(deviceIds, 4);        % 0·1번 카메라를 소프트웨어 동기화 캡처
VideoMultiCameraCaptureDemo(deviceIds, 0, 'cam'); % 카메라별 전용 무비 파일로 녹화
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `deviceIds` | 캡처할 카메라 장치 인덱스 벡터 | 연결된 모든 카메라 |
| `syncmode` | 동기화 방식(`0`: 자유 실행, `4`: 소프트웨어, `8`: FireWire 버스, `16`: 하드웨어 TTL 트리거) | `0` |
| `movieName` | 카메라별 무비 파일 이름 접두사(고유 카메라 번호가 뒤에 붙음) | 없음 (기록 안 함) |

## 주의할 점

- 기본 설정으로 각 카메라에 640×480 해상도·30 fps 캡처를 요청하며, 각 창 왼쪽 위에 프레임 타임코드와 프레임 간격을 표시합니다.
- 소스 코드 안에 Bayer 필터링 위치(카메라·호스트 CPU·오프라인 재생), 8 bpc 초과 고비트 깊이 형식, 무손실 기록 등 화질·CPU 부하·버스 대역폭 트레이드오프를 조절하는 하드코딩 파라미터가 많으므로 코드를 직접 열어 조정합니다.
- 파일 위치는 `Psychtoolbox/PsychDemos/VideoMultiCameraCaptureDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/VideoMultiCameraCaptureDemo](https://psychtoolbox.org/docs/VideoMultiCameraCaptureDemo) · 확인: 2026-12-26 · 관련: [VideoCaptureDemo](VideoCaptureDemo.md), [VideoRecordingDemo](VideoRecordingDemo.md), [OpenVideoCapture](../Screen/OpenVideoCapture.md)</sub>
