# DaqWriteCode — 프로그램 메모리 쓰기

> 📘 원문 번역본: [DaqWriteCode — 원문 충실 번역](../../docs-full-ko/PsychHardware/DaqWriteCode.md)

업데이트 모드로 전환된 USB-1208FS 장치의 프로그램 메모리(FLASH·ID·CONFIG·EEPROM)에 바이트 데이터를 기록하는 저수준 펌웨어 명령입니다.

## 자주 쓰는 예시

```matlab
daqDevice = DaqFind;
DaqPrepareDownload(daqDevice, 1);                          % 코드 업데이트 모드 진입
err = DaqWriteCode(daqDevice, hex2dec('000000'), bytes32); % 64바이트 경계에 32바이트 쓰기
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `DeviceIndex` | `PsychHID('Devices')` 기준 USB-1208FS 장치(인터페이스 0) 인덱스 | 필수 |
| `address` | 24비트 시작 주소(FLASH `0x000000`~`0x007AFF`, ID `0x200000`~`0x200007`, CONFIG `0x300000`~`0x30000F`, EEPROM `0xF00000`~`0xF03FFF`) | 필수 |
| `data` | 기록할 바이트 벡터(FLASH는 정확히 `32`바이트, 그 외 최대 `32`바이트) | 필수 |

## 주의할 점

- `DaqPrepareDownload`로 코드 업데이트 모드에 진입하지 않으면 쓰기 명령이 무시됩니다.
- FLASH 영역(`0x000000`~`0x007AFF`)에 쓸 때는 `length(data)`가 정확히 `32`여야 하며, `64`바이트 경계에서 시작하는 연속 `32`바이트 블록으로 전송해야 합니다.
- 실제 플래시 영구 반영 동작이 충분히 검증되지 않은 저수준 펌웨어 명령이므로 일반 실험 코드에서는 사용하지 않습니다.

---
<sub>출처: [psychtoolbox.org/docs/DaqWriteCode](https://psychtoolbox.org/docs/DaqWriteCode) · 확인: 2026-12-23 · 관련: [DaqPrepareDownload](DaqPrepareDownload.md), [DaqReadCode](DaqReadCode.md), [DaqMemWrite](DaqMemWrite.md), [Daq](Daq.md), [DaqTest](../PsychTests/DaqTest.md)</sub>
