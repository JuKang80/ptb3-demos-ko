# DaqMemRead — 설정 메모리(EEPROM) 읽기

> 📘 원문 번역본: [DaqMemRead — 원문 충실 번역](../../docs-full-ko/PsychHardware/DaqMemRead.md)

USB-1208FS 장치 내부의 비휘발성 설정 메모리(EEPROM)에서 지정한 주소부터 원하는 바이트 수만큼 데이터를 읽어 반환하는 함수입니다.

## 자주 쓰는 예시

```matlab
daqDevice = DaqFind;
memData = DaqMemRead(daqDevice, hex2dec('0080'), 16);        % 0x0080부터 16바이트 읽기
[memData, errList] = DaqMemRead(daqDevice, 0, 32);           % 오류 구조체 벡터까지 함께 받기
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `DeviceIndex` | `PsychHID('Devices')` 기준 USB-1208FS 장치(인터페이스 0) 인덱스 | 필수 |
| `address` | 읽기를 시작할 16비트 메모리 주소 | 필수 |
| `bytes` | 읽어 올 바이트 수(최대 `62`바이트) | 필수 |
| `errorstructure` *(2번째 반환)* | 내부 호출에서 발생한 오류 구조체 벡터 | 반환 생략 가능 |

## 주의할 점

- 한 번에 최대 `62`바이트까지 읽을 수 있으며, 더 큰 영역이 필요하면 주소를 옮겨가며 나누어 읽어야 합니다.
- EEPROM 전체 영역을 읽을 수 있지만, `0x000`~`0x07F` 영역에는 펌웨어 예약 데이터가 저장되어 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/DaqMemRead](https://psychtoolbox.org/docs/DaqMemRead) · 확인: 2026-12-23 · 관련: [DaqMemWrite](DaqMemWrite.md), [DaqWriteCode](DaqWriteCode.md), [Daq](Daq.md), [DaqTest](../PsychTests/DaqTest.md)</sub>
