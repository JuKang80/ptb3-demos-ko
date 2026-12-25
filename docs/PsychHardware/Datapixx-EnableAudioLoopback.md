# Datapixx('EnableAudioLoopback') — 오디오 루프백 켜기

- 원문: https://psychtoolbox.org/docs/Datapixx-EnableAudioLoopback
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`Datapixx('EnableAudioLoopback');`

오디오 출력에서 오디오 입력으로 가는 내부 루프백을 켜요. 그러면 오디오 출력 시스템에서 지금 재생 중인 소리가 오디오 입력 시스템에서 획득돼요. 오디오 입력 소프트웨어를 개발할 때 편리하게 쓸 수 있는 기능이에요.

루프백 데이터를 획득할 때는 출력 볼륨과 입력 게인 설정을 전부 무시해요. 획득한 데이터는 원본 출력 데이터와 정확히 같은 값이에요.

예제는 `DatapixxMicrophone*Demo` 파일들을 보세요.

같이 보기: `InitAudio`, `DisableAudioLoopback`, `SetMicrophoneSchedule`, `GetMicrophoneStatus`
