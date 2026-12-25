# Datapixx('SetGcdShiftHardwareMode') — 하드웨어 브리지 모드 정하기

- 원문: https://psychtoolbox.org/docs/Datapixx-SetGcdShiftHardwareMode
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`Datapixx('SetGcdShiftHardwareMode', mode);`

비디오 신호로 PROPixx에 정보를 보낼 때 쓰는 PROPixx 컨트롤러 모드를 정하는 명령이에요. `mode` 값은 셋 중 하나예요.

- 0: X와 Y를 0으로 강제해요.
- 1: X와 Y는 ADC0/1에서 온 부호 있는 16비트 숫자예요.
- 2: X와 Y는 DIN11:00과 DIN23:12에서 온 부호 있는 12비트 숫자예요.

[역주] 원문은 "video signal.The mode"처럼 마침표 뒤 공백이 빠져 있어요. 같이 보기에는 자기 자신인 `SetGcdShiftHardwareMode`만 들어 있어요.

같이 보기: `SetGcdShiftHardwareMode`
