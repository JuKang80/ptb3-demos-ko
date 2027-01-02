# OSXCompositorIdiocyTest — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/OSXCompositorIdiocyTest
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [OSXCompositorIdiocyTest — macOS 컴포지터 Flip 간섭 테스트](../../docs/PsychTests/OSXCompositorIdiocyTest.md)

---

##### > Psychtoolbox > PsychTests

`OSXCompositorIdiocyTest` - OS X 컴포지터의 잠재적 오동작을 테스트합니다.

### 사용법

```matlab
OSXCompositorIdiocyTest([testScreen=max][, distractorScreen]);
```

이 테스트는 OS X 데스크톱 컴포지터가 디스플레이의 전체 화면 창에서 `Screen('Flip')` 동작을 간섭하는지, 특히 듀얼 디스플레이 및 듀얼 창 구성에서 간섭이 발생하는지를 확인합니다.

테스트는 `'testScreen'`에서 300회의 흑백 `Flip`을 수행합니다. 그런 다음 선택적으로 `'distractorScreen'`에 전체 화면 창을 열고, `'testScreen'`에서 다시 300회의 흑백 `Flip`을 반복합니다. 두 번째 창은 아무 작업도 하지 않습니다.

관찰되어야 할 결과는 "PASS I"과 "PASS II" 모두에서 흑백 깜빡임(flicker)이 보이는 것입니다. 깜빡임이 보인다면 좋은 신호이지만, 시스템의 타이밍에 아무 문제가 없다는 보장은 아닙니다.

"PASS I"에서 깜빡임이 전혀 보이지 않는다면 시스템의 `Flip` 구현이 완전히 망가진 상태이며 타이밍에 민감한 어떠한 시각 자극에도 권장되지 않습니다.

"PASS I"에서는 깜빡임이 보이지만 `'distractorScreen'`에 방해(distractor) 창을 연 "PASS II"에서는 깜빡임이 보이지 않는다면, 이 시스템은 단일 디스플레이 자극에는 문제없을 수 있으나 듀얼 디스플레이(예: 양안, 입체시, `stereoMode 10`) 자극의 제시 타이밍과 타임스탬핑에는 문제가 있는 상태입니다.

이 테스트는 이중 버퍼 창(doublebuffered window)의 두 버퍼를 번갈아 전환하는 방식으로 동작합니다. 한 버퍼는 검은색으로, 다른 버퍼는 흰색으로 채워집니다.

- 운영체제와 그래픽 하드웨어가 이른바 페이지 플리핑(page-flipping) 방식으로 `Screen('Flip')`을 실행한다면 깜빡임이 관찰되며, 시각 자극의 타이밍과 타임스탬핑은 연구용 수준(research grade)이어야 합니다.
- 그러나 페이지 플리핑이 사용되지 않고 데스크톱 컴포지터가 트리플 버퍼 구성으로 활성화되어 있는 경우에도 여전히 깜빡임이 관찰될 가능성이 있습니다. 따라서 이 테스트를 성공적으로 통과하더라도 타이밍 문제로부터 100% 안전하다는 증명은 아닙니다.

깜빡임이 보이지 않는다면 데스크톱 컴포지터 또는 복사-스왑(copy-swapping)이 활성화된 상태이므로 제시 타이밍과 타임스탬프를 신뢰할 수 없습니다!

지금까지 알려진 바에 따르면 최소한 AMD 그래픽 하드웨어를 사용하는 OS X 10.8.5는 단일 창 / 단일 디스플레이 시각 자극에서는 정상 동작하지만 듀얼 창 자극에서는 **정상 동작하지 않습니다**.

이러한 OS X의 듀얼 디스플레이 자극 버그는 `Screen('Preference','ConserveVRAM', x);` 설정을 `x = 16384` 또는 `x = 8192`로 적용함으로써 해결하거나 우회할 수 있다는 정황이 있습니다. 결과는 유망해 보이지만 100% 확실하지는 않습니다.

또한 지금까지 알려진 바에 따르면 최소한 NVidia 그래픽 하드웨어를 사용하는 OS X 10.9~10.10은 어떠한 구성에서도 전혀 정상 동작하지 않습니다!

---

- 원문 파일 경로: `Psychtoolbox/PsychTests/OSXCompositorIdiocyTest.m`
