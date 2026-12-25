# Datapixx('StopAudioSchedule') — 오디오 파형 재생 스케줄 중지

- 원문: https://psychtoolbox.org/docs/Datapixx-StopAudioSchedule
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`Datapixx('StopAudioSchedule');`

오디오 파형 재생 스케줄 실행을 멈춰요. 실제 하드웨어 스케줄은 다음 `RegWr*` 명령으로 종료돼요.

`SetAudioSchedule`에서 `maxScheduleFrames`에 0이 아닌 값을 할당했다면, `StopAudioSchedule`을 호출하지 않고 스케줄이 자동으로 종료되게 둘 수 있어요.

예제는 `DatapixxAudio*Demo` 파일들을 보세요.

같이 보기: `InitAudio`, `SetAudioSchedule`, `StartAudioSchedule`, `GetAudioStatus`
