# Screen('WaitUntilAsyncFlipCertain') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-WaitUntilAsyncFlipCertain
> 확인 날짜: 2026-12-30
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('WaitUntilAsyncFlipCertain') — 비동기 Flip 실행 확정 시점 대기](../../docs/Screen/WaitUntilAsyncFlipCertain.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
[VBLTimestamp StimulusOnsetTime swapCertainTime] = Screen('WaitUntilAsyncFlipCertain', windowPtr);
```

온스크린 창 `'windowPtr'`에 대해 이전에 `Screen('AsyncFlipBegin', ...);`으로 시작한 비동기 `Flip` 연산이 다음 vertical retrace(화면 갱신 시점)에 실행되는 것이 확실해지거나 이미 실행 완료될 때까지 대기한 뒤, `Flip` 연산이 실행되었거나 실행될 시각의 타임스탬프를 반환합니다.

이 함수는 Linux 및 MacOS/X에서만 동작하며, Radeon X1000/HD2000/... 시리즈 이후의 최신 AMD/ATI 하드웨어(또는 이에 상응하는 FireGL 카드)에서만 작동합니다. MacOS/X에서는 이 기능이 동작하려면 `PsychtoolboxKernelDriver`가 로드되어 있어야 합니다(`help PsychtoolboxKernelDriver` 참고).

이 메서드는 그래픽 카드가 다음 vertical retrace 시점에 디스플레이 버퍼를 실제로 교체(swap)할지 그래픽 카드의 상태를 미리 읽어 판단함으로써, 그래픽 카드 과부하, 기타 시스템 과부하 조건, 또는 시스템 타이밍 지터(jitter)·지연으로 인해 버퍼 교체가 미뤄질 가능성이 없는지(즉, 교체가 확정되었는지) 확인합니다.

이상적으로는 자극 제시(stimulus onset)가 일어나기 몇 밀리초(ms) 전에 스크립트가 자극 제시 시점을 미리 알 수 있게 해 줍니다. 이를 통해 자극 제시와 매우 정밀하고 안정적으로 동기화되어야 하면서 약간의 시작 지연(startup latency)이 있어 미리 시작(headstart)해야 하는 다른 작업들을 먼저 개시할 수 있습니다. 예를 들어 사운드 출력이나 동작하는 데 수 밀리초가 걸리는 느린 트리거(trigger) 신호 출력 등이 여기에 해당합니다.

이 기능은 전체 화면(fullscreen) 모드에서만 동작하며 실험적(experimental) 기능으로 간주됩니다. 사용 중인 환경에서 안정적으로 동작할 수도 있고 그렇지 않을 수도 있습니다. 행운을 빕니다!

반환 인자 `'VBLTimestamp'`에는 실제 `Flip`이 일어날(또는 일어난) 시스템 시각(초 단위)의 고정밀 추정값이 반환됩니다. `'StimulusOnsetTime'`에는 자극 제시 시각(stimulus-onset time)의 추정값이 반환됩니다. `'swapCertainTime'`은 버퍼 교체 확정이 감지된 시스템 시각입니다.

### 관련 항목 (See also)

[AsyncFlipBegin](AsyncFlipBegin.md), [AsyncFlipCheckEnd](AsyncFlipCheckEnd.md), [AsyncFlipEnd](AsyncFlipEnd.md)
