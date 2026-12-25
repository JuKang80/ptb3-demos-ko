# Datapixx('EnablePropixxTScope') — PROPixx T-Scope 서브시스템 켜기

- 원문: https://psychtoolbox.org/docs/Datapixx-EnablePropixxTScope
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`Datapixx('EnablePropixxTScope');`

PROPixx T-Scope 서브시스템을 켜는 명령이에요. 켜면 들어오는 영상의 정상 표시는 종료돼요. 내부적으로 `RegWrRd` 호출이 포함돼 있어요.

예시는 `Propixx10kHzTScopeDemo.m`을 보세요.

같이 보기: `DisablePropixxTScope`, `EnablePropixxTScopePrepRequest`, `WritePropixxTScopePages`, `SetPropixxTScopeSchedule`, `StartPropixxTScopeSchedule`
