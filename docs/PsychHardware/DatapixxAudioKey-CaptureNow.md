# DatapixxAudioKey('CaptureNow') — 오디오 캡처 즉시 시작

- 원문: https://psychtoolbox.org/docs/DatapixxAudioKey
- 확인 날짜: 2026-12-25
- 번역 범위: 메인 페이지 하위 함수 설명 (단독 페이지 미확인)

`[startTimeBox, startTimeGetSecs] = DatapixxAudioKey('CaptureNow' [, maxDurationSecs=30][, startOffsetSecs=0][, bufferBaseAddress=20e6] [, numBufferFrames=maxScheduleFrames]);`

오디오 캡처를 즉시(시스템에서 가능한 최소 지연으로) 시작해요. `startOffsetSecs`를 반영해 캡처가 실제로 시작됐거나 시작될 시점의 Datapixx 시계 시간 타임스탬프 `startTimeBox`를 반환해요. 두 번째 선택 반환값 `startTimeGetSecs`로는 같은 타임스탬프를 Psychtoolbox `GetSecs()` 시간으로 바꿔 받을 수 있어요. 더 정확한 변환은 `PsychDataPixx`의 매핑 함수를 써요.

선택 인자 `startOffsetSecs`는 캡처 시작을 그만큼 초 단위로 늦춰요. `maxDurationSecs`는 캡처 시간의 상한으로, 그 시간이 지나면 자동으로 멈춰요. 기본값은 30초예요. 견고성과 효율을 위해 가능하면 합리적인 상한을 지정하라고 원문이 권해요. `bufferBaseAddress`는 캡처용 오디오 버퍼의 메모리 시작 주소이고, `numBufferFrames`는 버퍼 크기예요. 가능하면 기본 설정을 그대로 두라고 해요.

[역주] 원문은 "ie."로 표기해요. i.e.가 맞아요. 또 `numBufferFrames=maxScheduleFrames`의 `maxScheduleFrames`가 이 호출에서 무엇인지 원문에 설명이 없어 미확인이에요.
