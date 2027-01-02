# PsychDataPixx('FastBoxsecsToGetsecs') — Datapixx 시간을 GetSecs로 빠르게 변환

Datapixx 내부 시계 타임스탬프 `t`를 현재 시계 동기화 정보를 바탕으로 Psychtoolbox `GetSecs` 시간으로 빠르게 변환합니다.

## 자주 쓰는 예시

```matlab
PsychDataPixx('GetPreciseTime');
tGetSecs = PsychDataPixx('FastBoxsecsToGetsecs', boxTime);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `t` | Datapixx 내부 시계 기준 타임스탬프(초) | 필수 |
| `tgetsecs` *(반환)* | `GetSecs` 기준으로 빠르게 변환된 타임스탬프(초) | — |

## 주의할 점

- `PsychDataPixx('GetPreciseTime')`를 주기적으로 호출해 두 시계를 동기화할 때만 정확도가 유지됩니다.
- 실행 시간이 다소 걸리더라도 높은 정밀도가 필요하면 `PsychDataPixx('BoxsecsToGetsecs', t)`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychDataPixx](https://psychtoolbox.org/docs/PsychDataPixx) · 확인: 2026-12-25 · 관련: [PsychDataPixx](PsychDataPixx.md), [PsychDataPixx('BoxsecsToGetsecs')](PsychDataPixx-BoxsecsToGetsecs.md), [PsychDataPixx('GetPreciseTime')](PsychDataPixx-GetPreciseTime.md)</sub>
