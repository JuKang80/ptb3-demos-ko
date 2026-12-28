# Screen('DrawingFinished') — 프레임 그리기 완료 힌트 전달

> 📘 원문 번역본: [Screen('DrawingFinished') — 원문 충실 번역](../../docs-full-ko/Screen/DrawingFinished.md)

다음 `Screen('Flip')` 또는 `Screen('AsyncFlipBegin')` 전까지 추가 그리기 명령이 없음을 Psychtoolbox에 미리 알려 렌더링 성능을 최적화합니다.

## 자주 쓰는 예시

```matlab
Screen('FillRect', window, [255 255 255], stimulusRect);
Screen('DrawingFinished', window);
vblTimestamp = Screen('Flip', window);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtr` | 그리기를 마친 대상 창 핸들 | 생략 불가 |
| `dontclear` | 다음 `Flip`에 전달할 `dontclear` 플래그와 동일한 값 | 다음 `Flip` 기본값 |
| `sync` | `1`이면 직전 `Flip`부터 현재까지 그리기 완료 경과 시간(`telapsed`)을 동기 측정 | 측정 안 함 |

## 주의할 점

- 한 프레임(`Flip`과 다음 `Flip` 사이) 안에 여러 번 호출하면 성능이 떨어지거나 자극 표시 결과가 정의되지 않을 수 있으므로 반드시 한 번만 호출합니다.
- 이어지는 `Flip` 호출에 `dontclear` 플래그를 전달한다면 `DrawingFinished`에도 반드시 같은 `dontclear` 값을 넘겨야 합니다.
- `sync = 1`은 성능을 저하시키므로 실제 실험에서는 사용하지 않습니다. 성능 손실 없는 정밀 측정이 필요하면 `Screen('GetWindowInfo')`의 `infoType` `5`·`6`을 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-DrawingFinished](https://psychtoolbox.org/docs/Screen-DrawingFinished) · 확인: 2026-12-22 · 관련: [Flip](Flip.md), [AsyncFlipBegin](AsyncFlipBegin.md), [GetWindowInfo](GetWindowInfo.md)</sub>
