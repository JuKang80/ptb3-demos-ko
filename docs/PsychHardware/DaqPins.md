# DaqPins — Daq 장치 40핀 스크루 터미널 배치표

> 📘 원문 번역본: [DaqPins — 원문 충실 번역](../../docs-full-ko/PsychHardware/DaqPins.md)

USB-1208FS, USB-1408FS, USB-1608FS의 아날로그·디지털·동기화·트리거·카운터 스크루 터미널 핀 번호를 정리한 하드웨어 배선 참고 문서입니다.

## 자주 쓰는 예시

```matlab
help DaqPins                        % MATLAB 명령 창에서 40핀 배치표 확인
daqDevice = DaqFind;
voltage = DaqAIn(daqDevice, 8, 0);  % USB-1208FS 단일 종단 CH0(1번 핀) 읽기
```

## 인자 한눈에 보기

| 모델·영역 | 핀 번호 및 신호 배치 | 비고 |
|---|---|---|
| USB-1208FS 왼쪽(1~20, 차동) | 1~12: CH0~3 high/low + AGND, 13~14: D/A out 0~1, 15: AGND, 16: CAL, 17: GND, 18: TRIG in, 19: SYNC, 20: CTR | USB-1408FS는 16번 핀이 `2.5V` |
| USB-1208FS 왼쪽(1~20, 단일 종단) | 1~12: CH0~7 in + AGND(3, 6, 9, 12번), 13~20번은 차동 모드와 동일 | 단일 종단 입력 범위 ±10V 고정 |
| USB-1208FS 오른쪽(21~40) | 21~28: Port A0~A7, 29: GND, 30: +5V out, 31: GND, 32~39: Port B0~B7, 40: GND | 차동·단일 종단 공통 |
| USB-1608FS(1~40) | 왼쪽 1~16: CH0~7 in(홀수) / AGND(짝수), 17: CAL, 18~20: AGND / 오른쪽 21~35: DIO0~7(홀수) / GND(짝수), 36: SYNC, 37: TRIG_IN, 38: CTR, 39: PC +5V, 40: GND | 아날로그 출력(D/A) 핀 없음 |

## 주의할 점

- USB-1208FS와 USB-1608FS는 같은 40핀 외형이지만 아날로그 채널, CAL(16번 vs 17번), DIO, TRIG·SYNC·CTR 핀 위치가 다르므로 배선 전 모델명을 반드시 확인합니다.
- USB-1608FS의 `DaqDReadBit`/`DaqDWriteBit` 비트 번호 `0`~`7`은 오른쪽 열의 홀수 핀(21, 23, …, 35번)에 대응합니다.

---
<sub>출처: [psychtoolbox.org/docs/DaqPins](https://psychtoolbox.org/docs/DaqPins) · 확인: 2026-12-23 · 관련: [Daq](Daq.md), [DaqFunctions](DaqFunctions.md), [DaqDeviceIndex](DaqDeviceIndex.md), [DaqAIn](DaqAIn.md), [DaqDIn](DaqDIn.md), [DaqDOut](DaqDOut.md), [DaqTest](../PsychTests/DaqTest.md)</sub>
