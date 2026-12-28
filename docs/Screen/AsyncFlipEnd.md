# Screen('AsyncFlipEnd') — 비동기 Flip 완료 대기 후 결과 받기

> 📘 원문 번역본: [Screen('AsyncFlipEnd') — 원문 충실 번역](../../docs-full-ko/Screen/AsyncFlipEnd.md)

`Screen('AsyncFlipBegin')`으로 예약한 비동기 `Flip`이 끝날 때까지 기다린 뒤 타임스탬프와 진단 정보를 반환합니다.

## 자주 쓰는 예시

```matlab
Screen('AsyncFlipBegin', win);
% 다른 작업 수행 후 비동기 Flip 완료 대기
[vbl, onset, flipTime, missed, beampos] = Screen('AsyncFlipEnd', win);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtr` | 비동기 `Flip` 완료를 기다릴 온스크린 창 핸들 | 생략 불가 |

반환값 `[VBLTimestamp, StimulusOnsetTime, FlipTimestamp, Missed, Beampos]`는 자극 시작 시점 타임스탬프와 진단 정보를 반환합니다(`Screen Flip?` 참조).

## 주의할 점

- 진행 중인 비동기 `Flip`이 끝날 때까지 스크립트 실행을 멈추고(blocking) 기다립니다.
- 사전에 `AsyncFlipBegin`을 호출하지 않았다면 기다리지 않고 마지막으로 완료된 동기·비동기 `Flip`의 결과를 즉시 반환합니다.
- 실행을 멈추지 않고 완료 여부만 폴링하려면 `Screen('AsyncFlipCheckEnd')`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-AsyncFlipEnd](https://psychtoolbox.org/docs/Screen-AsyncFlipEnd) · 확인: 2026-12-23 · 관련: [AsyncFlipBegin](AsyncFlipBegin.md), [AsyncFlipCheckEnd](AsyncFlipCheckEnd.md), [WaitUntilAsyncFlipCertain](WaitUntilAsyncFlipCertain.md), [Flip](Flip.md), [DrawingFinished](DrawingFinished.md)</sub>
