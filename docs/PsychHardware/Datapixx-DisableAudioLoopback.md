# Datapixx('DisableAudioLoopback') — 오디오 루프백 끄기

- 원문: https://psychtoolbox.org/docs/Datapixx-DisableAudioLoopback
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`Datapixx('DisableAudioLoopback');`

오디오 출력에서 오디오 입력으로 가는 내부 루프백을 꺼요. 그러면 오디오 입력이 외부 입력 잭의 소리를 디코딩해요.

예제는 `DatapixxMicrophone*Demo` 파일들을 보세요.

같이 보기: `InitAudio`, `EnableAudioLoopback`, `SetMicrophoneSource`, `SetMicrophoneSchedule`, `GetMicrophoneStatus`
