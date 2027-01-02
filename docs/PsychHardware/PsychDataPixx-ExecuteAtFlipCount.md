# PsychDataPixx('ExecuteAtFlipCount') — 지정한 Flip 일련번호에 맞춰 명령 실행

지정한 Flip 일련번호(`targetFlipCount`)의 시각 자극 시작 시점에 동기화해 `eval()`로 `commandString`을 실행하고, 내부 Datapixx 명령을 PSYNC로 예약합니다.

## 자주 쓰는 예시

```matlab
nextFlip = PsychDataPixx('FlipCount') + 1;
PsychDataPixx('ExecuteAtFlipCount', nextFlip, 'Datapixx(''SetDoutValues'', 1);');
Screen('Flip', window);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `targetFlipCount` | 명령을 동기화할 `Screen('Flip')`·`AsyncFlipBegin` 일련번호(`[]`이면 다음 Flip) | 필수(`[]` 가능) |
| `commandString` | 해당 Flip 시점에 `eval()`로 실행할 MATLAB 명령 문자열 | 필수 |

## 주의할 점

- `commandString` 안에서는 `Screen()` 호출, OpenGL 명령, `Datapixx('RegWrPixelSync')`, `Datapixx('RegWrRdPixelSync')`를 엄격히 금지하며, 블로킹을 유발하는 `Datapixx('RegWrRd')`도 피해야 합니다.
- 주로 상위 수준 DataPixxToolbox 함수가 오디오·디지털·아날로그 입출력 스케줄을 시각 자극 갱신에 정확히 맞출 때 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychDataPixx](https://psychtoolbox.org/docs/PsychDataPixx) · 확인: 2026-12-25 · 관련: [PsychDataPixx](PsychDataPixx.md), [PsychDataPixx('FlipCount')](PsychDataPixx-FlipCount.md), [PsychDataPixx('RequestPsyncedUpdate')](PsychDataPixx-RequestPsyncedUpdate.md)</sub>
