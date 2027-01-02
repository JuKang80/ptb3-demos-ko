# DaqSetTrigger — 아날로그 입력 외부 트리거 에지 설정

> 📘 원문 번역본: [DaqSetTrigger — 원문 충실 번역](../../docs-full-ko/PsychHardware/DaqSetTrigger.md)

USB-1208FS의 아날로그 입력 스캔을 시작할 외부 트리거 신호가 상승 에지 또는 하강 에지 중 어느 쪽에 반응할지 설정하는 함수입니다.

## 자주 쓰는 예시

```matlab
daqDevice = DaqFind;
DaqSetTrigger(daqDevice, 1);        % 상승 에지(rising edge)에서 트리거
options.trigger = 1;                % DaqAInScan에서 외부 트리거 사용 활성화
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `DeviceIndex` | `PsychHID('Devices')` 기준 USB-1208FS 장치(인터페이스 0) 인덱스 | 필수 |
| `rising` | 트리거 감지 에지(`1`=상승 에지, `0`=하강 에지) | 필수 |

## 주의할 점

- 외부 트리거로 아날로그 스캔을 시작하려면 `DaqAInScan` 호출 시 `options.trigger = 1`을 함께 지정해야 합니다.
- 현재 장치에 설정된 트리거 에지 방향은 `DaqGetStatus`의 `status.rising` 필드로 확인할 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/DaqSetTrigger](https://psychtoolbox.org/docs/DaqSetTrigger) · 확인: 2026-12-23 · 관련: [DaqGetStatus](DaqGetStatus.md), [DaqAInScan](DaqAInScan.md), [DaqSetSync](DaqSetSync.md), [DaqPins](DaqPins.md), [Daq](Daq.md), [DaqTest](../PsychTests/DaqTest.md)</sub>
