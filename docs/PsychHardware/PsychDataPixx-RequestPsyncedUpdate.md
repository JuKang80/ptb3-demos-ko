# PsychDataPixx('RequestPsyncedUpdate') — 다음 Flip 시점에 맞춘 레지스터 갱신 요청

다음 `Screen('Flip')` 또는 `Screen('AsyncFlipBegin')`의 시각 자극 시작 시점에 동기화해 보류 중인 DataPixx 레지스터 설정을 적용하도록 요청합니다.

## 자주 쓰는 예시

```matlab
Datapixx('SetDoutValues', 1);
PsychDataPixx('RequestPsyncedUpdate');
Screen('Flip', window);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(인자 없음)* | 다음 Flip에서 PSYNC 픽셀 시퀀스를 내보내 보류 레지스터를 일괄 적용 | — |

## 주의할 점

- 호출 후 실제로 `Screen('Flip')` 또는 `Screen('AsyncFlipBegin')`이 실행되어야 PSYNC 토큰이 전송되고 장치가 설정을 반영합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychDataPixx](https://psychtoolbox.org/docs/PsychDataPixx) · 확인: 2026-12-25 · 관련: [PsychDataPixx](PsychDataPixx.md), [PsychDataPixx('ExecuteAtFlipCount')](PsychDataPixx-ExecuteAtFlipCount.md), [PsychDataPixx('PsyncTimeoutFrames')](PsychDataPixx-PsyncTimeoutFrames.md), [PsychDataPixx(-1)](PsychDataPixx-CallbackMinus1.md)</sub>
