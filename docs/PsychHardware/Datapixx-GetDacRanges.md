# Datapixx('GetDacRanges') — DAC 채널별 출력 전압 범위 조회

- 원문: https://psychtoolbox.org/docs/Datapixx-GetDacRanges
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`dacRanges = Datapixx('GetDacRanges')` — 모든 DAC 채널의 최소·최대 출력 전압을 담은 2차원 배열(2행 × nChans열)을 반환해요. 어느 행이 최소이고 어느 행이 최대인지는 원문에 명시되지 않았어요(미확인).

예제는 `DatapixxDac*Demo` 파일들을 보세요.

같이 보기: `SetDacVoltages`, `SetDacSchedule`
