# Datapixx('StartPropixxTScopeSchedule') — T-Scope 스케줄 시작

- 원문: https://psychtoolbox.org/docs/Datapixx-StartPropixxTScopeSchedule
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`Datapixx('StartPropixxTScopeSchedule');`

PROPixx T-Scope 스케줄 실행을 시작하는 명령이에요. 실제 하드웨어 스케줄은 다음 `RegWr*` 명령으로 개시되고, 그 뒤 `SetPropixxTScopeSchedule`에 지정한 `scheduleOnset`이 지나면 첫 T-Scope 이미지가 커버 페이지를 교체해요.

`StartPropixxTScopeSchedule`를 호출할 때마다 그 앞에 `SetPropixxTScopeSchedule` 호출이 있어야 해요. 즉 `StartPropixxTScopeSchedule`를 여러 번 호출하면 각각에 대응하는 `SetPropixxTScopeSchedule` 호출이 따로 필요해요.

[역주] 원문은 "preceeded"로 적혀 있고 닫는 괄호가 하나 더 붙어 있어요. 바른 철자는 "preceded"예요.

예시는 `Propixx10kHzTScopeDemo.m`을 보세요.

같이 보기: `SetPropixxTScopeSchedule`, `StopPropixxTScopeSchedule`, `EnablePropixxTScope`, `EnablePropixxTScopePrepRequest`, `WritePropixxTScopePages`
