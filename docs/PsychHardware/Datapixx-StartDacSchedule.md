# Datapixx('StartDacSchedule') — DAC 파형 재생 스케줄 시작

- 원문: https://psychtoolbox.org/docs/Datapixx-StartDacSchedule
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`Datapixx('StartDacSchedule')` — DAC 파형 재생 스케줄 실행을 시작해요. 실제 하드웨어 스케줄은 다음 `RegWr*` 명령으로 개시되고, 그 뒤 `SetDacSchedule`에 지정한 `scheduleOnset`이 지나면 첫 파형 샘플이 DAC에 도달해요.

`StartDacSchedule` 호출마다 그 앞에 `SetDacSchedule` 호출이 있어야 해요(즉 `StartDacSchedule`를 여러 번 호출하면 각각 자기 `SetDacSchedule` 호출이 필요해요).
[역주] 원문의 preceeded는 preceded의 오타예요.

예제는 `DatapixxDac*Demo` 파일들을 보세요.

같이 보기: `SetDacSchedule`, `StopDacSchedule`, `GetDacStatus`
