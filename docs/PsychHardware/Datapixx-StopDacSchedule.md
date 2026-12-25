# Datapixx('StopDacSchedule') — DAC 파형 재생 스케줄 중지

- 원문: https://psychtoolbox.org/docs/Datapixx-StopDacSchedule
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`Datapixx('StopDacSchedule')` — 실행 중인 DAC 파형 재생 스케줄을 멈춰요. 실제 하드웨어 스케줄은 다음 `RegWr*` 명령으로 종료돼요.

`SetDacSchedule`에서 `maxScheduleFrames`에 0이 아닌 값을 할당했다면 `StopDacSchedule`를 호출하지 않고 스케줄이 자동으로 종료되게 둬도 돼요.

예제는 `DatapixxDac*Demo` 파일들을 보세요.

같이 보기: `SetDacSchedule`, `StartDacSchedule`, `GetDacStatus`
