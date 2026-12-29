# Screen('WaitBlanking') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-WaitBlanking
> 확인 날짜: 2026-12-30
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('WaitBlanking') — 모니터 화면 갱신 주기 대기 (구버전 호환용)](../../docs/Screen/WaitBlanking.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
framesSinceLastWait = Screen('WaitBlanking', windowPtr [, waitFrames]);
```

지정한 횟수의 모니터 화면 갱신 주기(refresh interval) 동안 PTB의 실행을 멈추고 대기합니다. 다음 프레임의 시작을 기다리려면 `waitFrames=1`로 지정하거나 생략합니다(생략 시 기본값이 `1`입니다). `"windowPtr"`는 대기 대상 온스크린(onscreen) 창의 포인터입니다. `framesSinceLastWait`에는 직전 `Screen('WaitBlanking')` 또는 `Screen('Flip')` 호출이 반환된 시점부터 이번 `WaitBlanking` 호출이 반환될 때까지 경과한 비디오 갱신 주기 수가 담깁니다. 이 함수는 오직 구형 OS-9 PTB 코드를 계속 실행하기 위해서만 제공된다는 점에 유의하세요. 새로 작성하는 모든 코드에서는 `Screen('Flip')` 명령을 사용해야 합니다. `Flip`을 사용하면 자극 타이밍의 정확도와 신뢰성이 훨씬 높아지며, 수많은 새롭고 매우 유용한 기능도 사용할 수 있습니다.

**OS-9 PTB 호환성 안내 (COMPATIBILITY TO OS-9 PTB):** 구형 MacOS-9 또는 Windows Psychtoolbox용으로 작성된 예전 코드를 반드시 실행해야 하는 경우, 스크립트 최상단에 `Screen('Preference', 'EmulateOldPTB', 1)` 명령을 추가하여 호환 모드로 전환할 수 있습니다. 이렇게 하면 오프스크린 창(Offscreen windows)과 `WaitBlanking` 기능이 복원되지만, 동시에 OpenGL Psychtoolbox의 새로운 기능 대부분이 비활성화됩니다. 새로운 실험 코드는 절대로 구형 방식으로 작성하지 마세요. 에뮬레이션 모드는 비교적 새 기능이며 심각한 버그를 포함하고 있을 수 있으므로 각별히 주의하여 사용해야 합니다.

### 관련 항목 (See also)

[OpenWindow](OpenWindow.md), [Flip](Flip.md), `Screen('Preference', 'EmulateOldPTB', 1)`
