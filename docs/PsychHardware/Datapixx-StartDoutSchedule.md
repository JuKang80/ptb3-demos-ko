# Datapixx('StartDoutSchedule') — 디지털 출력 스케줄 시작

- 원문: https://psychtoolbox.org/docs/Datapixx-StartDoutSchedule
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`Datapixx('StartDoutSchedule');`

디지털 출력 파형 재생 스케줄 실행을 시작해요. 실제 하드웨어 스케줄은 다음 `RegWr`* 명령으로 시작되고, 그 뒤 첫 파형 샘플은 `SetDoutSchedule`에서 지정한 `scheduleOnset`이 지난 뒤 디지털 출력에 도달해요.

`StartDoutSchedule` 호출마다 그 앞에 `SetDoutSchedule` 호출이 있어야 해요(즉 `StartDoutSchedule`을 여러 번 호출하면 각각 자기 `SetDoutSchedule` 호출이 필요해요).
[역주] 원문은 이 문장에서 preceeded로 적고, 닫는 괄호 위치도 어긋나 있어요. preceded의 오타예요.

예제는 `DatapixxDout*Demo` 파일들을 보세요.

같이 보기: `SetDoutSchedule`, `StopDoutSchedule`, `GetDoutStatus`
