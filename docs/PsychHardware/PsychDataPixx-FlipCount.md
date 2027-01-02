# PsychDataPixx('FlipCount') — 마지막 Flip 명령 일련번호 조회

`Screen('Flip')` 계열 명령으로 실행된 가장 최근 시각 자극 갱신의 일련번호를 반환합니다.

## 자주 쓰는 예시

```matlab
currentCount = PsychDataPixx('FlipCount');
PsychDataPixx('ExecuteAtFlipCount', currentCount + 1, 'Datapixx(''SetDoutValues'', 255);');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `count` *(반환)* | 마지막으로 실행된 Screen Flip의 일련번호 | — |

## 주의할 점

- `PsychDataPixx('ExecuteAtFlipCount')`의 대상 번호를 계산하거나, `PsychDataPixx('GetLastOnsetTimestamp')`가 돌려준 `flipCount`와 현재 진행 상태를 대조할 때 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychDataPixx](https://psychtoolbox.org/docs/PsychDataPixx) · 확인: 2026-12-25 · 관련: [PsychDataPixx](PsychDataPixx.md), [PsychDataPixx('ExecuteAtFlipCount')](PsychDataPixx-ExecuteAtFlipCount.md), [PsychDataPixx('GetLastOnsetTimestamp')](PsychDataPixx-GetLastOnsetTimestamp.md)</sub>
