# Datapixx('SetGcdShiftHardwareTransform') — 하드웨어 입력과 픽셀 이동 변환 정하기

- 원문: https://psychtoolbox.org/docs/Datapixx-SetGcdShiftHardwareTransform
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`Datapixx('SetGcdShiftHardwareTransform', xGain, xOffset, yGain, yOffset);`

시선 조건부 디스플레이에서 하드웨어 입력과 픽셀 이동 사이의 변환을 정하는 명령이에요. PROPixx 컨트롤러는 하드웨어 입력을 x/y 픽셀 이동으로 바꿀 때 게인(gain)과 오프셋(offset)을 적용해요.

게인은 풀스케일 하드웨어 입력에서 몇 픽셀을 이동할지를 4로 나눈 값이에요. 예를 들어 기본값 512는 ADC 풀스케일 입력(+10V)이 이미지를 오른쪽으로 2048픽셀 이동시킨다는 뜻이에요. 오프셋은 픽셀 단위 그대로예요. 예를 들어 오프셋 10을 주면 위 +10V ADC 입력이 이미지를 2058픽셀 이동시켜요. 게인과 오프셋은 부호 있는 16비트 값으로 구현돼요.

[역주] 원문은 오프셋 예시를 "2058 instead of 1048 pixels"로 적었는데, 앞 문장의 2048과 비교하면 1048은 2048의 오타로 보여요.

같이 보기: `EnablePropixxGcdShift`, `EnablePropixxGcdShiftHardware`, `EnableGcdShiftHardwareBridge`, `SetGcdShiftHardwareMode`
