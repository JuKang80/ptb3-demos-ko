# Screen('Flip') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-Flip
> 확인 날짜: 2026-12-26
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (MIT/GPL 원저작자 귀속)
> 실기 검증: 미검증 (문서 번역 기준)
> 요약본: [Screen('Flip') — 버퍼를 바꾸고 타임스탬프 받기](../../docs/Screen/Flip.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
[VBLTimestamp StimulusOnsetTime FlipTimestamp Missed Beampos] = Screen('Flip', windowPtr [, when] [, dontclear] [, dontsync] [, multiflip]);
```

수직 귀선(vertical retrace)에 동기화하여 전면(front)과 후면(back) 디스플레이 표면을 전환(Flip)하고 완료 타임스탬프를 반환합니다.

`"windowPtr"`는 Flip 시점에 내용을 표시할 온스크린 창의 ID입니다.

`"when"`은 언제 Flip할지를 지정합니다. `0`(기본값)으로 설정하면 다음 가능한 비디오 귀선(video retrace) 시점에 Flip합니다. `when > 0`인 값으로 설정하면 시스템 시각 `'when'`에 도달한 뒤 첫 번째 비디오 귀선 시점에 Flip합니다.

`"dontclear"`를 `1`로 설정하면 Flip 이후 프레임버퍼를 지우지 않으며, 이를 통해 자극을 점진적으로 그릴 수 있습니다. 기본값은 `0`이며, 매 Flip 이후 프레임버퍼를 배경색으로 지웁니다. 값 `2`를 지정하면 Flip 이후 `Flip`이 프레임버퍼에 아무 작업도 수행하지 않게 됩니다. 이 경우 버퍼를 준비하는 책임은 사용자에게 있으며, Flip 이후 프레임버퍼는 정의되지 않은(undefined) 상태가 됩니다.

`"dontsync"`를 `0`(기본값)으로 설정하면 `Flip`은 수직 귀선(vertical retrace)에 동기화하며 Flip이 실제로 일어날 때까지 스크립트 실행을 일시 정지합니다. `1`로 설정하면 `Flip`은 여전히 자극 시작 시점을 수직 귀선(vertical retrace)에 동기화하지만, Flip이 일어날 때까지 기다리지 *않고* 즉시 반환하며 반환된 모든 타임스탬프는 무효가 됩니다. 값 `2`를 지정하면 `Flip`은 수직 귀선(vertical retrace)을 기다리거나 동기화하지 않고 자극을 *즉시* 표시합니다.

`"multiflip"`의 기본값은 `0`입니다. `0`보다 큰 값으로 설정하면 `Flip`은 지정한 온스크린 창 하나만이 아니라 *모든* 온스크린 창을 Flip합니다. 이를 통해 다중 디스플레이 스테레오 구성이나 하플로스코프(haploscope)처럼 여러 디스플레이에서 자극 시작 시점을 동기화할 수 있습니다. 화면 찢어짐(tearing) 없이 동작하려면 연결된 모든 디스플레이를 (어떤 방식으로든) 동기화해야 합니다.

`Flip`은 (선택적으로) 실제 Flip이 발생한 시스템 시각(초 단위)의 고정밀 추정치를 반환 인자 `'VBLTimestamp'`에 담아 반환합니다. 자극 시작 시점의 추정치는 `'StimulusOnsetTime'`으로 반환됩니다. 특수한 디스플레이 백엔드나 디스플레이 장치를 사용하는 경우에는 반환되는 타임스탬프의 의미와 정확도/신뢰도가 달라질 수 있다는 점에 유의하십시오. 특수한 HDR, VRR 또는 고비트 깊이 디스플레이 모드를 위한 선택적 Vulkan 디스플레이 백엔드에서는 드라이버가 추정된 자극 시작 시점만을 `'StimulusOnsetTime'`과 `'VBLTimestamp'` 양쪽에 동일한 값으로 반환할 수 있습니다. 특히 일반적으로 확장 현실(eXtended Reality, XR)로 통칭되는 가상현실(VR), 증강현실(AR), 혼합현실(MR) 특수 디스플레이에서는 대개 추정된 자극 시작 시점만이 다시 `'StimulusOnsetTime'`과 `'VBLTimestamp'` 양쪽에 반환됩니다. 반환된 자극 시작 시점 타임스탬프와 요청한 자극 시작 시점 `"when"` 준수 여부의 견고성, 신뢰성, 정밀도, 정확도는 구체적인 운영체제, Psychtoolbox 백엔드 드라이버, 제조사 제공 런타임 드라이버 및 하드웨어에 따라 크게 달라집니다. 또한 사용자가 선택하는 트레이드오프에 따라 정밀도를 높이는 대가로 지연 시간(latency)이 늘어나거나 성능·제시 프레임률이 낮아지는 경우가 많습니다. VR/AR/MR/XR 장치를 사용하는 경우 무엇을 기대할 수 있는지, 그리고 구체적인 실험 요구에 맞게 동작을 어떻게 조정할지 이해하려면 `'help PsychVRHMD'`에서 타이밍, 타임스탬프 기록, 정밀도 대 성능 트레이드오프 섹션을 주의 깊게 읽어 보십시오.

`'Beampos'`는 시간 측정이 수행된 시점의 모니터 스캔 빔(scanning beam) 위치입니다(정확성 검사에 유용합니다). 이 값은 일부 운영체제, 그래픽 카드 및 디스플레이 구성에서만 사용할 수 있습니다. `-1` 또는 `0`이 계속 반환되면 미지원을 뜻합니다.

`'FlipTimestamp'`는 `Flip` 실행이 끝나는 시점에 기록된 타임스탬프입니다. `FlipTimestamp`와 `VBLTimestamp`의 차이를 이용해 `Flip` 실행에 얼마나 시간이 걸렸는지 추정할 수 있습니다. 이는 예를 들어 EEG, fMRI 같은 데이터 수집 장치를 트리거하거나 소리 재생을 시작하기 위해 스크립트 실행을 수직 귀선에 동기화하려 할 때 타이밍 오차의 크기를 가늠하는 데 유용합니다.

> [역주] 원문에 `"how long Flips execution takes"`로 소유격 아포스트로피(`Flip's`)가 빠져 있습니다.

`'Missed'`는 요청한 자극 제시 마감 시한(presentation deadline)을 놓쳤는지 여부를 나타냅니다. 음수 값은 마감 시한이 지켜졌음을 뜻합니다. 양수 값은 마감 시한을 놓쳤음을 뜻합니다. 마감 시한 미달(deadline-miss) 자동 감지는 완벽하지 않으며, 대부분의 실험 구성에서는 꽤 잘 동작하지만 거짓 양성(false positive)과 거짓 음성(false negative)을 모두 보고할 수 있습니다. 타이밍에 엄격한 경우에는 제공된 타임스탬프나 추가 방법을 사용하여 직접 검증을 수행하십시오. VRR, HDR 또는 고비트 깊이 디스플레이 모드용 Vulkan 같은 특수 디스플레이 백엔드를 사용하거나 VR/AR/MR/XR 디스플레이와 함께 사용하는 경우, 현재로서는 `'Missed'` 값이 무의미하거나 신뢰할 수 없습니다. 현재로서는 표준 하드웨어의 표준 디스플레이 모드에서만 의미를 갖습니다.

### 관련 항목 (See also)

`DrawingFinished`, `WaitUntilAsyncFlipCertain`, `AsyncFlipBegin`, `AsyncFlipCheckEnd`, `AsyncFlipEnd`, [Flip](Flip.md)
