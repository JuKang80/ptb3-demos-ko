# Datapixx('StopDoutSchedule') — 디지털 출력 스케줄 종료

- 원문: https://psychtoolbox.org/docs/Datapixx-StopDoutSchedule
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`Datapixx('StopDoutSchedule');`

실행 중인 디지털 출력 파형 재생 스케줄을 종료해요. 실제 하드웨어 스케줄은 다음 `RegWr`* 명령으로 종료돼요.

`SetDoutSchedule`에서 `maxScheduleFrames`에 0이 아닌 값을 넣었다면 `StopDoutSchedule`을 호출하지 않아도 스케줄이 자동으로 끝나게 둘 수 있어요.

예제는 `DatapixxDout*Demo` 파일들을 보세요.

같이 보기: `SetDoutSchedule`, `StartDoutSchedule`, `GetDoutStatus`
