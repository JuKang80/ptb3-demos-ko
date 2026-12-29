# Screen('WaitUntilAsyncFlipCertain') — 비동기 Flip 실행 확정 시점 대기

> 📘 원문 번역본: [Screen('WaitUntilAsyncFlipCertain') — 원문 충실 번역](../../docs-full-ko/Screen/WaitUntilAsyncFlipCertain.md)

앞서 `Screen('AsyncFlipBegin')`으로 예약한 비동기 `Flip`이 다음 수직 귀선(vertical retrace)에서 지연 없이 실행될 것이 확정되거나 이미 완료될 때까지 대기하고, 예상·완료 시각과 확정 감지 시각을 반환합니다.

## 자주 쓰는 예시

```matlab
Screen('AsyncFlipBegin', window);
[vblTimestamp, stimulusOnsetTime, swapCertainTime] = Screen('WaitUntilAsyncFlipCertain', window);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtr` | 진행 중인 비동기 `Flip` 확정을 대기할 온스크린 창 핸들 | 생략 불가 |

반환값 `[VBLTimestamp, StimulusOnsetTime, swapCertainTime]`은 각각 실제 `Flip`이 일어날 예정이거나 이미 일어난 시각(초 단위 고정밀 추정치), 자극 시작 시점 추정치, 버퍼 스왑 확정이 감지된 시스템 시각입니다.

## 주의할 점

- 이상적인 경우 실제 자극 시작 시점보다 수 밀리초 앞서 스왑 확정을 알 수 있어, 시작 지연이 있는 오디오 출력이나 외부 트리거 신호를 시각 자극에 정밀 동기화할 때 유용합니다.
- Linux와 macOS의 전체 화면 모드에서 AMD/ATI `Radeon X1000/HD2000` 이상(또는 동급 `FireGL`) 그래픽 카드에서만 동작하며, macOS에서는 `PsychtoolboxKernelDriver`가 로드되어 있어야 합니다(`help PsychtoolboxKernelDriver` 참고).
- 실험적(experimental) 기능으로 분류되므로 사용 환경에 따라 안정적으로 동작하지 않을 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-WaitUntilAsyncFlipCertain](https://psychtoolbox.org/docs/Screen-WaitUntilAsyncFlipCertain) · 확인: 2026-12-23 · 관련: [AsyncFlipBegin](AsyncFlipBegin.md), [AsyncFlipCheckEnd](AsyncFlipCheckEnd.md), [AsyncFlipEnd](AsyncFlipEnd.md)</sub>
