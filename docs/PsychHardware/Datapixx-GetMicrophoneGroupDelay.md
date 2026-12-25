# Datapixx('GetMicrophoneGroupDelay') — 마이크 입력 그룹 지연 조회

- 원문: https://psychtoolbox.org/docs/Datapixx-GetMicrophoneGroupDelay
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`delay = Datapixx('GetMicrophoneGroupDelay', sampleRate);`

Datapixx Microphone IN 그룹 지연을 초 단위로 반환해요.

이 지연은 DATAPixx의 "MIC IN" 잭에 전압이 나타난 시점부터 오디오 입력 스케줄이 그 전압을 획득하는 시점까지의 시간이에요. CODEC이 동작하는 방식 때문에 이 지연은 샘플레이트에 따라 달라져요. 오디오 획득 타이밍을 가장 정밀하게 맞추려면 `SetMicrophoneSchedule`을 호출하기 전에 이 값을 `scheduleOnset` 인자에서 빼면 돼요.

예제는 `DatapixxAudioFeedbackDemo`를 보세요.

같이 보기: `InitAudio`, `SetMicrophoneSchedule`
