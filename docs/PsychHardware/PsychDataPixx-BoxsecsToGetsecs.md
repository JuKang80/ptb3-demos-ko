# PsychDataPixx('BoxsecsToGetsecs') — Datapixx 타임스탬프를 GetSecs로 정밀 재매핑

Datapixx 내부 시계로 기록된 타임스탬프 벡터 `t`를 Psychtoolbox `GetSecs` 시계 기준으로 정밀하게 변환하고 맞춤 정확도 지표를 반환합니다.

## 자주 쓰는 예시

```matlab
[tGetSecs, fitSD, clockRatio] = PsychDataPixx('BoxsecsToGetsecs', boxTimestamps);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `t` | Datapixx 내부 시계 기준 타임스탬프 벡터(초) | 필수 |
| `tgetsecs` *(반환)* | Psychtoolbox `GetSecs` 기준으로 재매핑된 타임스탬프 벡터 | — |
| `sd` *(반환)* | 두 시계 변환 함수 적합 오차의 표준편차 | — |
| `ratio` *(반환)* | 호스트 `GetSecs` 시계와 Datapixx 시계 간 속도 비율 추정치 | — |

## 주의할 점

- 반드시 DataPixx 장치가 아직 열려 있는 동안 호출해야 합니다.
- `PsychDataPixx('GetTimestampLog', 1)`과 같은 시계 보정 절차를 수행해 최대 약 1초가 걸리므로, 실시간 루프가 아닌 블록 끝이나 세션 종료 시점에 호출합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychDataPixx](https://psychtoolbox.org/docs/PsychDataPixx) · 확인: 2026-12-25 · 관련: [PsychDataPixx](PsychDataPixx.md), [PsychDataPixx('FastBoxsecsToGetsecs')](PsychDataPixx-FastBoxsecsToGetsecs.md), [PsychDataPixx('GetTimestampLog')](PsychDataPixx-GetTimestampLog.md), [PsychDataPixx('GetPreciseTime')](PsychDataPixx-GetPreciseTime.md)</sub>
