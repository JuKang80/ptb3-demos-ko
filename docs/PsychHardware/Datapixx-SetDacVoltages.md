# Datapixx('SetDacVoltages') — DAC 채널 전압 설정

- 원문: https://psychtoolbox.org/docs/Datapixx-SetDacVoltages
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`Datapixx('SetDacVoltages', channelVoltagePairs)` — DAC 채널 목록의 전압을 설정해요. `channelVoltagePairs`는 DAC 채널과 그 전압의 쌍 목록이에요. 예를 들어 `Datapixx('SetDacVoltages', [0 2.5 3 -2.5])`는 DAC 채널 0을 +2.5V로, 채널 3을 -2.5V로 설정해요. 2차원 배열도 넘길 수 있어요. 예를 들어 `Datapixx('SetDacVoltages', [0:3 ; 5 4 3 2])`는 ch0을 5V, ch1을 4V, ch2를 3V, ch3을 2V로 설정해요.

예제는 `DatapixxDac*Demo` 파일들을 보세요.

같이 보기: `GetDacVoltages`, `SetDacSchedule`, `EnableDacAdcLoopback`
