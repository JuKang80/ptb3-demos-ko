# Screen('AsyncFlipCheckEnd') — 비동기 Flip 완료 여부 즉시 확인

> 📘 원문 번역본: [Screen('AsyncFlipCheckEnd') — 원문 충실 번역](../../docs-full-ko/Screen/AsyncFlipCheckEnd.md)

`Screen('AsyncFlipBegin')`으로 예약한 비동기 `Flip`이 끝났는지 실행을 멈추지 않고(non-blocking) 확인합니다. 완료되었으면 타임스탬프와 진단 정보를 반환합니다.

## 자주 쓰는 예시

```matlab
[vbl, onset, flipTime, missed, beampos] = Screen('AsyncFlipCheckEnd', win);
if vbl > 0
    % 비동기 Flip 완료: onset 등 타임스탬프 활용
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtr` | 비동기 `Flip` 완료 여부를 확인할 온스크린 창 핸들 | 생략 불가 |

반환값 `[VBLTimestamp, StimulusOnsetTime, FlipTimestamp, Missed, Beampos]`는 자극 시작 시점 타임스탬프와 진단 정보를 담으며(`Screen Flip?` 참조), 아직 미완료이면 `VBLTimestamp`로 `0`을 반환합니다.

## 주의할 점

- 비동기 `Flip`이 끝나지 않았을 때는 멈추지 않고 `VBLTimestamp = 0`을 반환하므로, 이후 시점에 다시 호출해 확인해야 합니다.
- 사전에 `AsyncFlipBegin`을 호출하지 않았다면 동기 `Flip`이든 오래전 끝난 비동기 `Flip`이든 마지막으로 완료된 `Flip`의 결과를 반환합니다.
- 완료될 때까지 실행을 멈추고 기다려야 한다면 `Screen('AsyncFlipEnd')`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-AsyncFlipCheckEnd](https://psychtoolbox.org/docs/Screen-AsyncFlipCheckEnd) · 확인: 2026-12-23 · 관련: [AsyncFlipBegin](AsyncFlipBegin.md), [AsyncFlipEnd](AsyncFlipEnd.md), [WaitUntilAsyncFlipCertain](WaitUntilAsyncFlipCertain.md), [Flip](Flip.md), [DrawingFinished](DrawingFinished.md)</sub>
