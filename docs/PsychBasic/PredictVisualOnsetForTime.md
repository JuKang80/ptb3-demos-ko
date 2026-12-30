# PredictVisualOnsetForTime — Flip 요청 시각의 실제 화면 표시 시점 예측

> 📘 원문 번역본: [PredictVisualOnsetForTime — 원문 충실 번역](../../docs-full-ko/PsychBasic/PredictVisualOnsetForTime.md)

`Screen('Flip', window, when)`에 넘길 목표 시각 `when`이 모니터 주사율에 동기화되었을 때, 실제 자극이 화면에 표시될 예상 시작 시점(`onsetTime`)을 계산합니다. `PsychPortAudio` 등 다른 감각 자극을 시각 자극 시작 시점에 맞출 때 활용합니다.

## 자주 쓰는 예시

```matlab
flipInterval = Screen('GetFlipInterval', window);
targetFlipTime = GetSecs + 0.5;
predictedOnset = PredictVisualOnsetForTime(window, targetFlipTime, flipInterval);
Screen('Flip', window, targetFlipTime);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `window` | 대상 온스크린 창 핸들 | 필수 |
| `when` | `Screen('Flip', window, when)`에 전달할 목표 시각 | 필수 |
| `refreshinterval` | 계산에 사용할 화면 갱신 간격 | `Screen('GetFlipInterval', window)` 반환값 |

## 주의할 점

- `Screen('Flip')`은 요청한 `when`과 같거나 이후인 가장 가까운 수직 귀선(vertical retrace) 소거 구간에 화면을 갱신합니다. 자극 그리기가 너무 복잡해 `when` 마감까지 끝나지 못하면 Flip이 지연되며 예측값도 실제와 어긋납니다.
- **환경별 예측 오차**: Linux FOSS 그래픽 드라이버(Intel·AMD·NVIDIA 및 일부 SoC)에서는 수 마이크로초 수준, 빔 위치 조회(beamposition queries) 지원 시스템에서는 200µs 미만입니다. 빔 위치 조회를 지원하지 않는 시스템에서는 수직 귀선 소거 구간을 보정할 수 없어 최악의 경우 최대 1ms까지 이르게 예측될 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/PredictVisualOnsetForTime](https://psychtoolbox.org/docs/PredictVisualOnsetForTime) · 확인: 2026-12-25 · 관련: [Flip](../Screen/Flip.md), [GetFlipInterval](../Screen/GetFlipInterval.md), [PsychPortAudio](../PsychSound/PsychPortAudio.md)</sub>
