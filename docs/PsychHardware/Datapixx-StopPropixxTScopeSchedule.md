# Datapixx('StopPropixxTScopeSchedule') — T-Scope 스케줄 정지

- 원문: https://psychtoolbox.org/docs/Datapixx-StopPropixxTScopeSchedule
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`Datapixx('StopPropixxTScopeSchedule');`

PROPixx T-Scope 스케줄 실행을 멈추는 명령이에요. 실제 하드웨어 스케줄은 다음 `RegWr*` 명령으로 종료돼요.

`SetPropixxTScopeSchedule`에서 `maxScheduleFrames`에 0이 아닌 값을 줬다면, `StopPropixxTScopeSchedule`를 호출하지 않아도 스케줄이 자동으로 끝나게 둘 수 있어요.

예시는 `Propixx10kHzTScopeDemo.m`을 보세요.

같이 보기: `StartPropixxTScopeSchedule`
