# Datapixx('StartAudioSchedule') — 오디오 파형 재생 스케줄 시작

- 원문: https://psychtoolbox.org/docs/Datapixx-StartAudioSchedule
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`Datapixx('StartAudioSchedule');`

오디오 파형 재생 스케줄 실행을 시작해요. 실제 하드웨어 스케줄은 다음 `RegWr*` 명령으로 시작되고, 그 뒤 첫 파형 샘플은 `SetAudioSchedule`에서 지정한 `scheduleOnset` 뒤에 재생돼요.

모든 `StartAudioSchedule` 호출 앞에는 `SetAudioSchedule` 호출이 preceeded돼야 해요(즉, 여러 번의 `StartAudioSchedule` 호출은 각각 자기만의 `SetAudioSchedule)` 호출이 필요해요).

[역주] 원문은 `preceded`를 `preceeded`로 적었고, `SetAudioSchedule)`처럼 닫는 괄호 위치도 어긋나 있어요.

예제는 `DatapixxSimonGame`, `DatapixxAudio*Demo` 파일들을 보세요.

같이 보기: `InitAudio`, `SetAudioSchedule`, `StopAudioSchedule`, `GetAudioStatus`
