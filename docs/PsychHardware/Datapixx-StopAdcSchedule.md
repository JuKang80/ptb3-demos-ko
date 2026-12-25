# Datapixx('StopAdcSchedule') — ADC 수집 스케줄 종료

- 원문: https://psychtoolbox.org/docs/Datapixx-StopAdcSchedule
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`Datapixx('StopAdcSchedule')` — 실행 중인 ADC 아날로그 수집 스케줄을 멈춰요. 실제 하드웨어 스케줄은 다음 `RegWr*` 명령으로 종료돼요.

`SetAdcSchedule`에서 `maxScheduleFrames`에 0이 아닌 값을 줬다면, `StopAdcSchedule`를 호출하지 않고 스케줄이 자동으로 끝나게 둬도 돼요.

예제는 `DatapixxAdc*Demo` 파일들을 보세요.

같이 보기: `SetAdcSchedule`, `StartAdcSchedule`, `GetAdcStatus`
