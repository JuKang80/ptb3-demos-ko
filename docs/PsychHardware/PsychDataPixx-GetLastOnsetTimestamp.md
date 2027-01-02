# PsychDataPixx('GetLastOnsetTimestamp') — 마지막 기록 Flip 타임스탬프 조회

가장 최근에 기록된 Flip의 시각 자극 시작 시점(onset) 타임스탬프를 DataPixx 시계와 `GetSecs` 시계 기준으로 함께 반환합니다.

## 자주 쓰는 예시

```matlab
Screen('Flip', window);
[boxTime, getsecsTime, flipCount, currentFlip] = PsychDataPixx('GetLastOnsetTimestamp');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `boxTime` *(반환)* | DataPixx 내부 시계로 측정한 자극 시작 시각(초) | — |
| `getsecsTime` *(반환)* | Psychtoolbox `GetSecs` 시계로 환산한 자극 시작 시각(초) | — |
| `flipCount` *(반환)* | 반환된 타임스탬프가 속한 Flip 일련번호 | — |
| `currentFlipcount` *(반환)* | 가장 최근 실행된 Screen Flip의 일련번호 | — |

## 주의할 점

- `PsychDataPixx('LogOnsetTimestamps', mode)`를 `0`이 아닌 값으로 켜 두고, `Screen('Flip')`·`AsyncFlipCheckEnd`·`AsyncFlipEnd` 호출이 성공한 뒤에야 유효한 값을 얻을 수 있습니다.
- `PsychDataPixx('GetPreciseTime')`를 자주 호출하지 않으면 `getsecsTime` 오차가 커지므로, 가장 정확한 `GetSecs` 기록이 필요하면 세션 종료 시 `PsychDataPixx('GetTimestampLog', 1)`을 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychDataPixx](https://psychtoolbox.org/docs/PsychDataPixx) · 확인: 2026-12-25 · 관련: [PsychDataPixx](PsychDataPixx.md), [PsychDataPixx('LogOnsetTimestamps')](PsychDataPixx-LogOnsetTimestamps.md), [PsychDataPixx('GetTimestampLog')](PsychDataPixx-GetTimestampLog.md), [PsychDataPixx('GetPreciseTime')](PsychDataPixx-GetPreciseTime.md)</sub>
