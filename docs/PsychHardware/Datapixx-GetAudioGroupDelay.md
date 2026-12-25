# Datapixx('GetAudioGroupDelay') — 오디오 출력 군지연 조회

- 원문: https://psychtoolbox.org/docs/Datapixx-GetAudioGroupDelay
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`delay = Datapixx('GetAudioGroupDelay', sampleRate);`

Datapixx Audio OUT 군지연(group delay)을 초 단위로 반환해요.

스케줄이 데이터 샘플을 CODEC으로 보낸 시점부터, 그 샘플이 Datapixx의 "Audio OUT" 잭에서 최대 출력이 되는 시점까지의 시간이에요.

CODEC이 동작하는 방식 때문에 이 지연은 샘플레이트의 함수예요. 오디오 자극 타이밍을 가장 정밀하게 맞추려면, `SetAudioSchedule`을 호출하기 전에 이 값을 `scheduleOnset` 매개변수에서 뺄 수 있어요.

예제는 `DatapixxAudioFeedbackDemo`를 보세요.

같이 보기: `InitAudio`, `SetAudioSchedule`
