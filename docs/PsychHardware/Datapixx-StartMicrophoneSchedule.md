# Datapixx('StartMicrophoneSchedule') — 오디오 획득 스케줄 시작

- 원문: https://psychtoolbox.org/docs/Datapixx-StartMicrophoneSchedule
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`Datapixx('StartMicrophoneSchedule');`

오디오 획득 스케줄 실행을 시작해요. 실제 하드웨어 스케줄은 다음 `RegWr*` 명령으로 시작되고, 그 뒤 오디오 입력은 `SetMicrophoneSchedule`에서 지정한 `scheduleOnset`이 지난 뒤 첫 샘플을 획득해요.

`StartMicrophoneSchedule`을 호출할 때마다 그 전에 `SetMicrophoneSchedule`을 호출해야 해요(즉 `StartMicrophoneSchedule`을 여러 번 호출하면 각각 자기 `SetMicrophoneSchedule` 호출이 필요해요).
- [역주] 원문은 "preceeded"로 적혀 있어요. preceded의 오타로 보여요. 또 괄호가 하나 더 닫혀 있어요.

예제는 `DatapixxMicrophone*Demo`와 `DatapixxAudioFeedbackDemo` 파일들을 보세요.

같이 보기: `SetMicrophoneSchedule`, `StopMicrophoneSchedule`, `GetMicrophoneStatus`, `ReadMicrophoneBuffer`
