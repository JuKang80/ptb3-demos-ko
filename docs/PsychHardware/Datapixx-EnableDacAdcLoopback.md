# Datapixx('EnableDacAdcLoopback') — DAC 출력에서 ADC 입력으로 내부 루프백 켜기

- 원문: https://psychtoolbox.org/docs/Datapixx-EnableDacAdcLoopback
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`Datapixx('EnableDacAdcLoopback')` — DAC 출력에서 ADC 입력으로 가는 내부 루프백(loopback)을 켜요. DAC 출력 채널에 프로그램한 전압이 ADC 입력 채널에 그대로 나타나요. 아날로그 수집·분석 루틴을 개발할 때 편리한 기능으로, DAC 스케줄러에서 재생되는 시뮬레이션 아날로그 파형으로 루틴을 테스트할 수 있어요.

시스템에는 ADC 채널이 DAC 채널보다 많아서 다음 루프백 매핑을 사용해요.

[역주] 원문 "the following loopback mapping used"는 동사(is)가 빠진 표기예요.

- DAC0이 ADC0/2/4/6/8/10/12/14를 구동해요.
- DAC1이 ADC1/3/5/7/9/11/13/15를 구동해요.
- DAC2가 REF0을 구동해요.
- DAC3이 REF1을 구동해요.

예제는 `DatapixxAdc*Demo` 파일들을 보세요.

같이 보기: `DisableDacAdcLoopback`, `GetAdcStatus`
