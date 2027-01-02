# DaqReadCode — 프로그램 메모리 읽기

> 📘 원문 번역본: [DaqReadCode — 원문 충실 번역](../../docs-full-ko/PsychHardware/DaqReadCode.md)

USB-1208FS의 프로그램 메모리에서 지정한 24비트 주소부터 원하는 바이트 수만큼 데이터를 읽어 반환하는 저수준 함수입니다.

## 자주 쓰는 예시

```matlab
daqDevice = DaqFind;
codeBytes = DaqReadCode(daqDevice, hex2dec('000000'), 32);  % 프로그램 메모리 32바이트 읽기
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `DeviceIndex` | `PsychHID('Devices')` 기준 USB-1208FS 장치(인터페이스 0) 인덱스 | 필수 |
| `address` | 읽기를 시작할 24비트 프로그램 메모리 주소 | 필수 |
| `bytes` | 읽어 올 바이트 수(최대 `62`바이트) | 필수 |

## 주의할 점

- 한 번에 최대 `62`바이트까지만 읽을 수 있으므로, 큰 코드 영역을 읽으려면 주소를 증가시키며 반복 호출합니다.
- 일반 실험용 데이터 수집이 아니라 펌웨어 점검·개발 목적의 저수준 명령입니다.

---
<sub>출처: [psychtoolbox.org/docs/DaqReadCode](https://psychtoolbox.org/docs/DaqReadCode) · 확인: 2026-12-23 · 관련: [DaqWriteCode](DaqWriteCode.md), [DaqMemRead](DaqMemRead.md), [Daq](Daq.md), [DaqTest](../PsychTests/DaqTest.md)</sub>
