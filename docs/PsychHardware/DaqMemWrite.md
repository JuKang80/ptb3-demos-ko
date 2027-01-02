# DaqMemWrite — 비휘발성 메모리(EEPROM) 쓰기

> 📘 원문 번역본: [DaqMemWrite — 원문 충실 번역](../../docs-full-ko/PsychHardware/DaqMemWrite.md)

USB-1208FS의 비휘발성 EEPROM 메모리에 지정한 주소부터 바이트 데이터를 기록하는 저수준 함수입니다.

## 자주 쓰는 예시

```matlab
daqDevice = DaqFind;
userBytes = uint8([1, 2, 3, 4]);
err = DaqMemWrite(daqDevice, hex2dec('0100'), userBytes);  % 사용자 영역에 4바이트 기록
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `DeviceIndex` | `PsychHID('Devices')` 기준 USB-1208FS 장치(인터페이스 0) 인덱스 | 필수 |
| `address` | 쓰기를 시작할 16비트 메모리 주소 | 필수 |
| `data` | 기록할 바이트 벡터(원소 1개 = 1바이트, 최대 `59`바이트) | 필수 |

## 주의할 점

- `0x000`~`0x07F` 주소 범위는 펌웨어용으로 예약되어 있어 쓸 수 없습니다.
- EEPROM에는 공장 교정 계수와 시스템 정보도 저장되어 있으므로, 사용자 데이터 영역 주소를 정확히 확인한 뒤 기록합니다.

---
<sub>출처: [psychtoolbox.org/docs/DaqMemWrite](https://psychtoolbox.org/docs/DaqMemWrite) · 확인: 2026-12-23 · 관련: [DaqMemRead](DaqMemRead.md), [DaqWriteCode](DaqWriteCode.md), [Daq](Daq.md), [DaqTest](../PsychTests/DaqTest.md)</sub>
