# Datapixx('EnableAdcFreeRunning') — ADC 프리러닝 모드 켜기

- 원문: https://psychtoolbox.org/docs/Datapixx-EnableAdcFreeRunning
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`Datapixx('EnableAdcFreeRunning')` — 아날로그-디지털 변환기의 프리러닝(free-running) 모드를 켜요. 프리러닝 모드에서는 하드웨어 ADC 부품이 시스템 최대 속도인 200kHz로 계속 변환해요. 프리러닝 모드가 아니면 하드웨어 부품은 ADC 스케줄이 새 데이터를 요구하는 정확한 순간에만 변환을 시작해요.

권장 사용법은 `GetAdcVoltages`를 수동으로 호출해 낮은 속도로 아날로그 입력을 모니터링할 때만 프리러닝 모드를 켜는 거예요. 고속 아날로그 수집 스케줄을 돌릴 때는 프리러닝 모드를 끄는 편이 좋아요. 그러면 샘플링 개구(sampling aperture)의 5마이크로초 불확실성이 사라져요.

예제는 `DatapixxAdc*Demo` 파일들을 보세요.

같이 보기: `DisableFreeRunning`, `GetAdcStatus`

[역주] 같이 보기의 `DisableFreeRunning`은 `DisableAdcFreeRunning`에서 Adc가 빠진 표기로 보여요.
