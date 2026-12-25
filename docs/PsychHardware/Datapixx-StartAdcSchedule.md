# Datapixx('StartAdcSchedule') — ADC 수집 스케줄 시작

- 원문: https://psychtoolbox.org/docs/Datapixx-StartAdcSchedule
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`Datapixx('StartAdcSchedule')` — ADC 아날로그 수집 스케줄을 실행하기 시작해요. 실제 하드웨어 스케줄은 다음 `RegWr*` 명령으로 시작되고, 그 뒤 ADC는 `SetAdcSchedule`에 지정한 `scheduleOnset`이 지난 뒤 첫 샘플을 수집해요.

`StartAdcSchedule`를 호출할 때마다 그 앞에 `SetAdcSchedule` 호출이 있어야 해요. 즉 `StartAdcSchedule`를 여러 번 호출하면 각각 자기 `SetAdcSchedule` 호출이 필요해요.

예제는 `DatapixxAdc*Demo` 파일들을 보세요.

같이 보기: `SetAdcSchedule`, `StopAdcSchedule`, `GetAdcStatus`, `ReadAdcBuffer`

[역주] 원문의 "preceeded"는 "preceded"의 오타로 보여요. 또 `SetAdcSchedule)`처럼 닫는 괄호가 링크 안에 들어간 표기가 있어요.
