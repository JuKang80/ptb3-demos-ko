# DelayedSoundFeedbackDemo — 지연 제어 오디오 피드백 데모

- 원문: https://psychtoolbox.org/docs/DelayedSoundFeedbackDemo
- 확인 날짜: 2026-12-26
- 번역 범위: 핵심 발췌 (파라미터와 플랫폼별 팁 중심 재구성)

`DelayedSoundFeedbackDemo([reqlatency=150 ms][, duplex=0][, freq]=48000[, minLatency=10 ms][, device][, channels=2])`

[역주] 호출 구문에서 `[, freq]=48000` 부분은 괄호 위치가 어긋나 보여요. 본문 설명으로는 `freq` 기본값이 자동 감지예요.

정확한 피드백 타이밍에 의존한다면 측정 장비로 이 스크립트의 타이밍을 테스트하라고 원문은 강하게 경고해요. PsychPortAudio로 지연을 제어한 오디오 피드백을 보여 주는 데모로, 기본 녹음 장치에서 소리를 캡처한 뒤 선택한 지연만큼 늦춰 기본 출력 장치로 재생해요.

- `reqlatency`: 소리 입력과 출력 사이에 원하는 피드백 지연(ms)이에요. 0이면 해당 환경에서 가능한 가장 낮은 지연을 요청하고, 기본값은 150ms예요. 최소 지연은 운영체제·사운드카드 드라이버·하드웨어 성능에 제약되며, 아주 좋은 시스템만 5ms 아래로, 좋은 시스템은 20ms 아래로 갈 수 있다고 해요.
- `duplex`: 전이중(full-duplex)과 반이중(half-duplex) 모드 선택이에요. 기본값 0은 반이중 2회, 즉 심플렉스 모드이고 1은 전이중 모드예요. 주어진 시스템에서는 둘 중 하나만 안정적으로 동작해요.
- `freq`: 샘플링 주파수(Hz)이고 기본값은 자동 감지예요. Intel Mac 내장 사운드칩은 최대 96000Hz, 고급 사운드카드는 경우에 따라 192000Hz까지 허용해요. 주파수를 올리면 최소 지연은 줄지만 시스템 부하와 글리치 가능성은 늘어요.
- `minLatency`: 드라이버 튜닝 파라미터이자 피드백 최소 지연의 하드 제약이에요. OSX에서는 무시되고 Linux와 MS-Windows에서 지연 대 안정성 튜닝에 써요. 기본값은 10ms예요.
- `device`: 쓸 사운드카드의 선택적 장치 인덱스예요.
- `channels`: 쓸 입력·출력 채널 수이고 기본값은 2예요.

플랫폼별 팁으로, OSX Intel Mac 내장 칩에서는 `duplex = 0`과 96000Hz를, 최저 지연 모드에서는 `reqlatency = 0`과 `duplex = 1`을 시도하라고 해요. MS-Windows에서는 최소 지연에 `reqlatency = 0`, 제어된 지연에는 양수 값을 쓰고, `minLatency`는 오류나 딱딱거리는 소리 같은 아티팩트가 없을 만큼 낮게, `freq`는 캡처+재생에서 쓸 수 있는 최고값으로 맞추라고 해요. 예로 Soundblaster Audigy ZS 2는 이 모드에서 최대 48000Hz로 제한되는 것으로 보인다고 해요. Linux에서는 일반론이 어렵지만 일부 카드는 잘 튜닝하면 2ms 미만의 극히 낮은 지연도 가능하다고 해요. 낮은 지연이 필요하면 `help InitializePsychSound`를 꼼꼼히 읽거나 포럼에 문의하라고 안내해요.

파일 위치는 `Psychtoolbox/PsychDemos/DelayedSoundFeedbackDemo.m`이에요.

[역주] 원문의 "mininum", "tused", "freq'ency"는 각각 minimum, used, frequency의 오타로 보여요.
