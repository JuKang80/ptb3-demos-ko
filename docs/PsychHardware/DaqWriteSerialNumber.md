# DaqWriteSerialNumber — 장치 일련번호 새로 쓰기

> 📘 원문 번역본: [DaqWriteSerialNumber — 원문 충실 번역](../../docs-full-ko/PsychHardware/DaqWriteSerialNumber.md)

USB-1208FS 장치에 8바이트 문자열 형태의 새 일련번호를 기록해 같은 컴퓨터에 연결된 여러 장치를 구분할 수 있게 하는 함수입니다.

## 자주 쓰는 예시

```matlab
daqDevice = DaqFind;
err = DaqWriteSerialNumber(daqDevice, '00000001');  % 8자 ASCII 일련번호 기록
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `DeviceIndex` | `PsychHID('Devices')` 기준 USB-1208FS 장치(인터페이스 0) 인덱스 | 필수 |
| `serialstring` | 새 일련번호 8자 문자열(보통 ASCII 숫자 또는 16진수, 예: `'00000001'`) | 필수 |

## 주의할 점

- 기록한 새 일련번호는 즉시 적용되지 않으며, 장치를 하드웨어 리셋(USB 재연결 등)한 뒤부터 반영됩니다.
- 장치 식별 정보를 영구 변경하는 저수준 명령이므로 여러 USB-1208FS를 구분해야 할 때만 신중히 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/DaqWriteSerialNumber](https://psychtoolbox.org/docs/DaqWriteSerialNumber) · 확인: 2026-12-23 · 관련: [DaqWriteCode](DaqWriteCode.md), [DaqDeviceIndex](DaqDeviceIndex.md), [DaqReset](DaqReset.md), [Daq](Daq.md), [DaqTest](../PsychTests/DaqTest.md)</sub>
