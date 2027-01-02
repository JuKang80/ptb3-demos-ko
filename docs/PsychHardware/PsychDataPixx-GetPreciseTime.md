# PsychDataPixx('GetPreciseTime') — 두 시계 대응 관계와 오차 범위 조회

DataPixx 내부 시계와 Psychtoolbox `GetSecs` 시계를 동시에 조회해 대응 시각과 오차 범위(`confidence`)를 반환하고 두 시계를 동기화합니다.

## 자주 쓰는 예시

```matlab
[getsecsTime, boxTime, confidence] = PsychDataPixx('GetPreciseTime');
fprintf('시계 동기화 오차 상한: %.4f ms\n', confidence * 1000);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `getsecs` *(반환)* | `boxsecs`에 대응하는 Psychtoolbox `GetSecs` 시각(초) | — |
| `boxsecs` *(반환)* | DataPixx 내부 시계 시각(초) | — |
| `confidence` *(반환)* | 두 타임스탬프 대응의 오차 범위(초) | — |

## 주의할 점

- 장치를 열 때 자동으로 한 번 호출되며, 실험 중 주기적으로 호출하면 `GetLastOnsetTimestamp`와 `FastBoxsecsToGetsecs`의 변환 정확도를 높일 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychDataPixx](https://psychtoolbox.org/docs/PsychDataPixx) · 확인: 2026-12-25 · 관련: [PsychDataPixx](PsychDataPixx.md), [PsychDataPixx('FastBoxsecsToGetsecs')](PsychDataPixx-FastBoxsecsToGetsecs.md), [PsychDataPixx('BoxsecsToGetsecs')](PsychDataPixx-BoxsecsToGetsecs.md), [PsychDataPixx('GetLastOnsetTimestamp')](PsychDataPixx-GetLastOnsetTimestamp.md)</sub>
