# DaqCInit / DaqCIn — 외부 이벤트 카운터 초기화 및 읽기

USB Daq 장치의 `CTR` 단자에 입력되는 외부 펄스 전이를 세는 32비트 이벤트 카운터를 `0`으로 초기화(`DaqCInit`)하거나 현재 누적 횟수를 읽는(`DaqCIn`) 함수입니다.

## 자주 쓰는 예시

```matlab
daqDevice = DaqFind;
err = DaqCInit(daqDevice);       % 32비트 이벤트 카운터를 0으로 초기화
WaitSecs(1.0);
pulseCount = DaqCIn(daqDevice);  % 1초 동안 CTR 핀에 들어온 전이 횟수 읽기
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `DeviceIndex` | `PsychHID('Devices')` 기준 Daq 장치(인터페이스 0) 인덱스 | 필수 |

## 주의할 점

- `DaqCIn`은 장치 나사 단자의 `CTR` 핀에 들어온 외부 신호 전이를 누적한 32비트 정수 값을 반환합니다.
- 새 측정 구간을 시작하기 전에 `DaqCInit`으로 카운터를 `0`으로 리셋해 이전 누적값을 비웁니다.

---
<sub>출처: [psychtoolbox.org/docs/DaqCInit](https://psychtoolbox.org/docs/DaqCInit), [psychtoolbox.org/docs/DaqCIn](https://psychtoolbox.org/docs/DaqCIn) · 확인: 2026-12-23 · 관련: [Daq](Daq.md), [DaqPins](DaqPins.md), [DaqFunctions](DaqFunctions.md), [DaqTest](../PsychTests/DaqTest.md)</sub>
