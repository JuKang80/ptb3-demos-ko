# Datapixx('EnablePropixxTScopePrepRequest') — PROPixx T-Scope 표지 페이지 불러와 표시

- 원문: https://psychtoolbox.org/docs/Datapixx-EnablePropixxTScopePrepRequest
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`Datapixx('EnablePropixxTScopePrepRequest');`

현재 영상 프레임이 끝날 때까지 기다린 뒤, T-Scope 영상의 표지 페이지(cover page)를 불러와 보여 주는 명령이에요.

T-Scope는 `DisablePropixxTScopePrepRequest`에서 `EnablePropixxTScopePrepRequest`로 넘어가는 전이가 필요해요.

예시는 `Propixx10kHzTScopeDemo.m`을 보세요.

같이 보기: `EnablePropixxTScope`, `DisablePropixxTScopePrepRequest`, `WritePropixxTScopePages`, `SetPropixxTScopeSchedule`, `StartPropixxTScopeSchedule`
