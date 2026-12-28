# Screen('AsyncFlipBegin') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-AsyncFlipBegin
> 확인 날짜: 2026-12-29
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('AsyncFlipBegin') — 비동기 화면 전환(Flip) 예약](../../docs/Screen/AsyncFlipBegin.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
[VBLTimestamp StimulusOnsetTime FlipTimestamp Missed Beampos] = Screen('AsyncFlipBegin', windowPtr [, when] [, dontclear] [, dontsync] [, multiflip]);
```

지정한 온스크린 창에 대해 전면(front)과 후면(back) 디스플레이 표면의 비동기 Flip을 예약합니다.

`"windowPtr"`는 Flip 시점에 내용을 표시할 온스크린 창의 ID입니다. `"when"`은 요청하는 자극 시작 시점(stimulus onset time)이며, 값이 `0`이거나 인자를 생략하면 다음 가능한 수직 귀선(vertical retrace) 시점에 Flip하도록 요청합니다.

다른 모든 매개변수의 의미와 설명은 `'Screen Flip?'` 도움말을 참고하십시오.

이전에 예약한 비동기 Flip이 아직 진행 중인 상태에서 이 명령을 호출하면, 대기 중인 해당 비동기 Flip이 완료될 때까지 기다린 뒤 그 결과(타임스탬프 등)를 반환합니다. 진행 중인 작업이 없다면 가장 최근에 완료된 비동기 또는 동기 Flip의 결과를 반환합니다. 이전 Flip이 완료되기를 기다리고 그 결과를 반환하는 것은 편의 기능입니다. 대부분의 경우 스크립트 실행과 Flip 타이밍을 더 정밀하게 제어하려면, 아래에 언급된 완료 처리 명령인 `Screen('AsyncFlipCheckEnd')` 또는 `Screen('AsyncFlipEnd')` 중 하나를 사용하여 비동기 Flip 작업의 최종 결과와 타이밍 정보를 수집하는 편이 더 바람직합니다.

`Screen('AsyncFlipBegin', ...)`과 더 흔히 쓰이는 `Screen('Flip', ...)`의 차이는 `Screen('Flip')`이 동기적으로 동작한다는 점입니다. 즉 Flip 작업이 끝날 때까지, 적어도 요청한 시작 마감 시한 `'when'`이 지날 때까지 코드 실행이 일시 정지됩니다.

`Screen('AsyncFlipBegin')`은 요청한 시각 `'when'`(또는 `'when'`을 생략한 경우 다음 수직 귀선)에 Flip을 수행할 모든 준비를 마친 뒤, 즉시 코드로 제어권을 돌려줍니다. 코드는 계속 실행되면서 다른 온스크린 창의 Flip을 예약하거나 키보드·마우스 입력을 조회하는 등의 다른 작업을 수행할 수 있습니다.

`Screen('AsyncFlipCheckEnd')` 및 `Screen('AsyncFlipEnd')` 명령을 사용하면 비동기 Flip의 진행 상태를 확인하거나 완료될 때까지 기다린 뒤 완료된 Flip의 타이밍 정보를 수집할 수 있습니다.

일반적으로는 타당한 이유가 없는 한 비동기 Flip 사용을 피하고 기존의 `'Flip'`을 사용해야 합니다. 비동기 Flip에는 다음과 같은 여러 제약과 단서가 따르기 때문입니다.

- 비동기 Flip이 진행 중인 동안에는 `Screen()`이나 OpenGL로 할 수 있는 작업이 제한됩니다. 부모 온스크린 창이 비동기 Flip 상태에 있는 동안에는 해당 창의 텍스처나 오프스크린 창에 대해 아무 작업도 수행할 수 없습니다. 비동기 Flip 작업에 참여하고 있지 않은 온스크린 창에만 접근할 수 있습니다.
- Psychtoolbox 이미지 처리 파이프라인을 활성화하면 비동기 Flip 도중의 그리기 제약 대부분이 완화됩니다. 비동기 Flip이 대기 중인 창을 포함해 어떤 창에나 그릴 수 있습니다. 비동기 Flip이 진행 중인 동안에는 비동기 Flip 중인 온스크린 창에 대한 `Screen('GetImage')` 명령만 금지되며, 오프스크린 창에서도 문제가 발생할 수 있습니다. 그러나 이는 다소 이론적인 이야기입니다. 실제로는 많은 운영체제, 그래픽 드라이버 및 그래픽 카드가 시스템 버그나 설계 제약으로 인해 병렬 그리기와 비동기 Flip의 부하를 제대로 감당하지 못합니다. 이러한 시스템에서는 타이밍 불일치, 성능 저하가 나타날 수 있으며, 일부 시스템에서는 시각 자극 손상, 오작동 또는 심각한 시스템 충돌(예: ATI Radeon X1600을 장착한 Apple MacOS/X 10.4.11)까지 발생할 수 있습니다.
- 안정적으로 동작한다고 허용된 제한된 `Screen`/OpenGL 명령 집합조차도 가급적 피하는 것이 좋습니다. 일부 그래픽 하드웨어와 드라이버는 이러한 동시 그래픽 작업을 처리할 때 자극 시작 시점 타이밍 정확도가 저하될 수 있기 때문입니다. 즉 자극 마감 시한 누락과 타이밍 글리치가 더 많이 발생하거나, 컴퓨터·그래픽 카드·운영체제 버전에 따라 동작이 일관되지 않을 수 있습니다. 결국 이 기능은 사운드, I/O, 키보드 확인 등 `Screen`과 무관한 작업을 수행할 수 있게 해 주는 용도입니다.
- Flip의 병렬 처리는 CPU, GPU 및 운영체제에 추가 부하를 주므로 추가 오버헤드가 발생하며, 시스템이 동시 부하를 안정적으로 감당하지 못하면 절대적인 그리기 성능이 저하되고 타이밍 문제와 글리치가 더 늘어날 수 있습니다.
- 병렬로 실행되는 모든 코드가 그렇듯, 비동기 Flip을 사용한 코드는 올바르게 구현하기가 더 어렵고 디버깅도 훨씬 까다롭습니다.
- `0`이 아닌 `"multiflip"` 인자를 사용하는 것은 허용되지 않습니다.
- 감마 테이블(gamma tables)의 비동기 업데이트는 안정적으로 동작하지 않을 가능성이 높습니다.
- `stereomode 10`(두 개의 독립된 온스크린 창)에서의 스테레오 자극 제시는 타이밍이 안정적이지 않거나 화면 찢어짐(tearing) 아티팩트가 발생할 가능성이 높습니다.
- 이미징 파이프라인의 `'UserspaceBufferDrawingPrepare'` 훅 체인(hook-chain) 사용은 허용되지 않습니다.

전반적인 입장은 대부분의 코드는 비동기 Flip 없이도 효율적으로 작성할 수 있다는 것이며, 따라서 이 기능은 그렇지 않은 소수의 까다로운 특수 상황에서 이점이 비용을 상회할 때만 사용하도록 제공됩니다.

### 관련 항목 (See also)

`DrawingFinished`, `WaitUntilAsyncFlipCertain`, [AsyncFlipBegin](AsyncFlipBegin.md), [AsyncFlipCheckEnd](AsyncFlipCheckEnd.md), [AsyncFlipEnd](AsyncFlipEnd.md), [Flip](Flip.md)
