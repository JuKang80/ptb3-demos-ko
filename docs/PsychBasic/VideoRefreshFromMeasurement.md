# VideoRefreshFromMeasurement — 디스플레이 프레임 간격 정밀 측정

> 📘 원문 번역본: [VideoRefreshFromMeasurement — 원문 충실 번역](../../docs-full-ko/PsychBasic/VideoRefreshFromMeasurement.md)

온스크린 창이 표시된 디스플레이의 비디오 리프레시 간격(주사율의 역수, 프레임 지속 시간)을 가능한 한 정확하게 측정해 초 단위로 반환합니다.

## 자주 쓰는 예시

```matlab
refreshInterval = VideoRefreshFromMeasurement(window);      % 기본 600샘플로 프레임 간격 측정
refreshRateHz = 1 / refreshInterval;                        % 주사율(Hz) 환산
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `window` | 디스플레이 프레임 간격을 측정할 온스크린 창 핸들 | 필수 |
| `samples` | 측정에 사용할 리프레시 샘플 수 | `600` |

## 주의할 점

- **3단계 자동 폴백(fallback)**: 먼저 macOS의 저수준 수직 귀선(VBL) 인터럽트 타임스탬프로 측정을 시도하고, 지원하지 않으면 빔 위치(beam position) 측정으로, 그것도 실패하면 `Screen('GetFlipInterval')` 결과로 순차 대체합니다.
- 기본값 `samples=600`은 60 Hz 디스플레이 기준 약 10초가 걸릴 수 있으므로, 실험 시작 전 초기화 단계에서 한 번만 호출합니다.

---
<sub>출처: [psychtoolbox.org/docs/VideoRefreshFromMeasurement](https://psychtoolbox.org/docs/VideoRefreshFromMeasurement) · 확인: 2026-12-25 · 관련: [GetFlipInterval](../Screen/GetFlipInterval.md)</sub>
