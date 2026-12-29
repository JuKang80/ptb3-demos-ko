# Screen('GetFlipInterval') — 모니터 실측 Flip 간격(초) 조회

> 📘 원문 번역본: [Screen('GetFlipInterval') — 원문 충실 번역](../../docs-full-ko/Screen/GetFlipInterval.md)

지정한 온스크린 창의 모니터 `Flip` 간격 추정치를 초(second) 단위로 반환합니다. 인자를 생략하면 `OpenWindow` 초기 보정 값을 즉시 반환하고, `nrSamples`를 양수로 지정하면 새로 측정합니다.

## 자주 쓰는 예시

```matlab
flipInterval = Screen('GetFlipInterval', window);                                            % 초기 보정된 실측 간격(초) 조회
[flipInterval, validSamples, flipStdDev] = Screen('GetFlipInterval', window, 100, 5e-5, 10); % 100표본 고정밀 재측정
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtr` | `Flip` 간격을 조회할 온스크린 창 핸들 | 생략 불가 |
| `nrSamples` | 새로 측정할 최소 유효 표본 수 (`0`보다 큰 값 지정 시 재측정 루프 실행) | 재측정 안 함 (캐시 반환) |
| `stddev` | 측정 루프 수렴 목표로 삼는 표준편차 상한 (초) | `50` 마이크로초 (`5e-5`) |
| `timeout` | 측정이 수렴하지 않을 때 루프를 중단하는 최대 대기 시간 (초) | `10`초 |

반환값 `[monitorFlipInterval, nrValidSamples, stddev]`은 1밀리초 미만 정확도의 실측 `Flip` 간격(초), 수집된 유효 표본 수, 최종 표준편차입니다.

## 주의할 점

- `Screen('OpenWindow')` 실행 시 이미 최소 `50`개 표본(표준편차 `100`마이크로초 미만 목표, 최대 `15`초)으로 자동 보정하므로, 더 높은 정밀도가 필요할 때만 `nrSamples`를 지정해 재측정합니다.
- 프레임 순차 스테레오(`stereomode` `1` 또는 `11`)를 쓰거나, 고해상도에서 높은 `multiSample` 안티앨리어싱 때문에 단일 주사 주기 안에 렌더링이 끝나지 않으면 `Flip` 간격이 모니터 주사 간격의 **2배**로 보고될 수 있습니다.
- 주사율(Hz)이 아니라 간격(초)을 반환하므로 실측 주사율이 필요하면 `1 / flipInterval`로 계산합니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-GetFlipInterval](https://psychtoolbox.org/docs/Screen-GetFlipInterval) · 확인: 2026-12-22 · 관련: [OpenWindow](OpenWindow.md), [Flip](Flip.md), [NominalFrameRate](NominalFrameRate.md)</sub>
