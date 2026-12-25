# Datapixx('GetAdcVoltages') — ADC 채널별 최근 샘플 전압 조회

- 원문: https://psychtoolbox.org/docs/Datapixx-GetAdcVoltages
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`[adcDataVoltages, adcRefVoltages] = Datapixx('GetAdcVoltages')` — 모든 ADC 입력 채널에서 가장 최근에 샘플링된 전압 목록을 반환해요.

- `adcDataVoltages`: 아날로그 데이터 입력 전압이에요.
- `adcRefVoltages`: 차동 수집(differential acquisition)에 쓸 수 있는 추가 기준 입력 전압이에요.

[역주] Datapixx 개요 페이지의 사용법에는 반환값이 `adcVoltages` 하나로만 적혀 있고, 이 단독 페이지에는 두 개로 적혀 있어요. 어느 쪽이 실제 호출과 맞는지는 미확인이에요.

마지막 ADC 샘플이 일어난 시점은 ADC 프리러닝(free-running) 설정에 따라 달라져요.

예제는 `DatapixxAdc*Demo` 파일들을 보세요.

같이 보기: `EnableAdcFreeRunning`, `EnableDacAdcLoopback`, `SetAdcSchedule`
