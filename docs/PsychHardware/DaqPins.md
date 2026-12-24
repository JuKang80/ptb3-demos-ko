# DaqPins — Daq 장치 핀 배치표

- 원문: https://psychtoolbox.org/docs/DaqPins
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (핀 표 전체)

## USB-1208FS (40핀)

4채널 차동(differential) 모드와 8채널 단일 종단(single-ended) 모드 두 가지 배치가 있어요. 오른쪽 열(21~40번)은 두 모드 공통이에요.

왼쪽 열(1~20번):
- 차동 모드: 1 CH0 in high, 2 CH0 in low, 3 AGND, 4 CH1 in high, 5 CH1 in low, 6 AGND, 7 CH2 in high, 8 CH2 in low, 9 AGND, 10 CH3 in high, 11 CH3 in low, 12 AGND, 13 D/A out 0, 14 D/A out 1, 15 AGND, 16 CAL, 17 GND, 18 TRIG in, 19 SYNC, 20 CTR
- 단일 종단 모드: 1 CH0 in, 2 CH1 in, 3 AGND, 4 CH2 in, 5 CH3 in, 6 AGND, 7 CH4 in, 8 CH5 in, 9 AGND, 10 CH6 in, 11 CH7 in, 12 AGND, 13 D/A out 0, 14 D/A out 1, 15 AGND, 16 CAL, 17 GND, 18 TRIG in, 19 SYNC, 20 CTR

오른쪽 열(21~40번, 공통): 21~28 Port A0~A7, 29 GND, 30 +5V out, 31 GND, 32~39 Port B0~B7, 40 GND.

USB-1408FS는 16번 핀이 2.5V로 표기된 것만 빼면 USB-1208FS와 같아요.

## USB-1608FS (40핀)

- 왼쪽 열: 1 CH0 in, 2 AGND, 3 CH1 in, 4 AGND, 5 CH2 in, 6 AGND, 7 CH3 in, 8 AGND, 9 CH4 in, 10 AGND, 11 CH5 in, 12 AGND, 13 CH6 in, 14 AGND, 15 Ch7 in, 16 AGND, 17 CAL, 18 AGND, 19 AGND, 20 AGND
- 오른쪽 열: 21 DIO0, 22 GND, 23 DIO1, 24 GND, 25 DIO2, 26 GND, 27 DIO3, 28 GND, 29 DIO4, 30 GND, 31 DIO5, 32 GND, 33 DIO6, 34 GND, 35 DIO7, 36 SYNC, 37 TRIG_IN, 38 CTR, 39 PC +5V, 40 GND

같이 보기: Daq, DaqFunctions, DaqTest, DaqDeviceIndex, DaqDIn, DaqDOut, DaqAIn, DaqAOut, DaqAInScan, DaqAOutScan.

[역주] 원문 USB-1608FS 표의 15번 핀만 "Ch7 in"으로 대소문자가 달라요. 다른 채널 표기(CH0~CH6)와 같은 CH7로 보면 돼요.
