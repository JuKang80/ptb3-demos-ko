# Datapixx('SetPropixxTScopeProgram') — T-Scope 마이크로코드 프로그램 전송

- 원문: https://psychtoolbox.org/docs/Datapixx-SetPropixxTScopeProgram
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`Datapixx('SetPropixxTScopeProgram', program);`

PROPixx T-Scope 시스템에 마이크로코드 프로그램을 보내는 명령이에요.

인자는 열이 2개인 배열이에요. 프로그램의 각 행에는 마이크로코드 명령이 하나씩 들어 있어요. PROPixx는 최대 1024개 명령을 지원해요.

[역주] 원문은 "maximum of 1024 commandsThe first column"으로 마침표와 공백이 빠져 두 문장이 붙어 있어요.

첫째 열에는 제시할 프레임 인덱스가 들어 있어요. 둘째 열에는 그 프레임을 제시할 횟수가 들어 있어요. 프레임 횟수가 0이면 프로그램은 마지막 프레임을 계속 보여 줘요.

같이 보기: `EnablePropixxTScope`, `SetPropixxTScopeSchedule`, `StartPropixxTScopeSchedule`, `SetPropixxTScopeMode`, `SetPropixxTScopeProgramAddress`
