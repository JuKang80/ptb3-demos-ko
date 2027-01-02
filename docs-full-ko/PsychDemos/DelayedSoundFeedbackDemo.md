# DelayedSoundFeedbackDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/DelayedSoundFeedbackDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [DelayedSoundFeedbackDemo — 지연 제어 오디오 피드백 데모](../../docs/PsychDemos/DelayedSoundFeedbackDemo.md)

---

##### > Psychtoolbox > PsychDemos

```matlab
DelayedSoundFeedbackDemo([reqlatency=150 ms][, duplex=0][, freq]=48000[, minLatency=10 ms][, device][, channels=2])
```

### 주의: 정확한 피드백 타이밍에 의존한다면 측정 장비로 이 스크립트의 타이밍을 반드시 테스트하십시오!!!

새로운 Psychtoolbox 사운드 드라이버 `PsychPortAudio()`를 사용하여 제어된 지연(controlled delay)이 있는 오디오 피드백을 구현하는 방법을 시연합니다.

기본 녹음 장치에서 소리를 캡처한 뒤, 선택 가능한 지연을 두고 기본 출력 장치를 통해 재생합니다.

### 매개변수와 그 의미 (Parameters and their meaning)

- `reqlatency`: 소리 입력과 출력 사이의 원하는 피드백 지연 시간(밀리초 단위)입니다. `0`을 지정하면 해당 구성에서 가능한 가장 낮은 지연 시간을 요청합니다. 기본값은 150밀리초입니다. 달성 가능한 최소 지연 시간은 운영체제, 사운드 카드 드라이버, 컴퓨터 하드웨어 및 사운드 하드웨어의 성능에 의해 제약된다는 점에 유의하십시오. 매우 높은 품질의 시스템만 5밀리초 미만의 지연 시간을 달성할 수 있고, 좋은 시스템은 20밀리초 미만까지 가능하지만, 성능이 낮은 구성에서는 20밀리초보다 훨씬 큰 지연 시간만 허용될 수 있습니다. 타이밍 결함(timing glitches)이나 들리는 잡음(audible artifacts) 없이 안정적으로 저지연을 달성하려면 이 데모의 매개변수와 시스템 설정을 모두 주의 깊게 조정해야 할 수 있습니다. 최적의 매개변수 조합은 시스템 구성마다 다릅니다.

### `duplex` = 전이중(full-duplex) 모드와 반이중(half-duplex) 모드 선택

사용 중인 사운드 하드웨어에 따라 `duplex`를 기본값 `0`(반이중 모드 2개, 즉 단방향(simplex) 모드)으로 두거나 `1`(전이중 모드)로 설정해야 합니다. 특정 시스템에서는 둘 중 하나만 안정적으로(또는 아예) 동작합니다.
OSX에서는 사운드 하드웨어에 따라 다릅니다. IntelMac은 반이중 모드에서 잘 동작하고, 일부 PowerMac은 전이중 모드가 필요할 수 있습니다. 그러나 `reqlatency == 0` 최소 지연 모드를 제외하면, 최소한 Intel 기반 Macintosh 컴퓨터의 내장 사운드 칩에서는 단방향(simplex) 모드가 OSX에서 훨씬 높은 정확도와 신뢰성을 제공합니다. Linux에서는 사용하는 사운드 카드에 따라 성능이 다릅니다.

- `freq`: 샘플링 주파수(Hz)입니다. 기본값은 자동 감지(auto-detect)입니다. 달성 가능한 최댓값은 사용 중인 사운드 카드에 따라 달라집니다. Intel Mac의 내장 사운드 칩은 최대 96000 Hz를 허용하며, 고급 사운드 카드는 상황에 따라 192000 Hz를 허용할 수 있습니다. 주파수를 높이면 최소 지연 시간은 줄어들지만 시스템 부하와 결함(glitch) 발생 확률이 높아집니다.
- `minLatency`: 드라이버용 튜닝 매개변수이자 피드백에서 달성 가능한 최소 지연 시간의 엄격한 제약(hard-constraint)입니다. OSX에서는 무시되지만, Linux와 MS-Windows에서는 지연 시간과 안정성 사이의 균형을 맞추는 데 사용할 수 있습니다. 고급 카드는 기본값 10밀리초보다 훨씬 낮은 값도 허용할 수 있지만, 보급형 카드는 더 낮은 설정에서 오작동할 수 있습니다.
- `device`: 사용할 사운드 카드의 선택 장치 인덱스입니다.
- `channels`: 사용할 입력 및 출력 채널 수입니다. 기본값은 `2`입니다.

### 환경별 구체적 팁 (Specific tips for different setups)

- **OSX(Intel Mac 내장 사운드 칩):** 제어된 저지연 피드백을 위해서는 `duplex = 0`과 `freq = 96000` Hz를 선택하십시오. 최저 지연 모드를 위해서는 `reqlatency = 0`과 `duplex = 1`을 시도해 볼 수 있습니다.
- **MS-Windows:** 최소 지연 피드백에는 `reqlatency = 0`을, 제어된 지연 피드백에는 양수 값을 사용하십시오. `minLatency` 매개변수를 조정하면서 드라이버 오류 메시지나 지지직거리는 잡음·정전기 같은 오디오 결함이 발생하지 않는 가장 낮은 값으로 설정하십시오. `freq`(주파수)는 가능한 한 높게 설정해 보십시오. 캡처와 재생을 동시에 사용할 때 허용되는 최고 주파수는 사운드 카드 매뉴얼을 확인하십시오(예: Soundblaster Audigy ZS 2는 이 모드에서 최대 48000 Hz로 제한되는 것으로 보입니다).
- **Linux:** 일반적인 단언은 어렵지만, 적절히 튜닝하면 일부 사운드 카드에서 2밀리초 미만의 극도로 낮은 지연 시간을 달성할 수 있습니다. 관련 팁은 인터넷에서 검색하십시오.

저지연이 필요하다면 `help InitializePsychSound`를 주의 깊게 읽거나 포럼에 문의하십시오.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/DelayedSoundFeedbackDemo.m`
