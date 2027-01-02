# DaqPrepareDownload — 프로그램 메모리 다운로드 모드 전환

> 📘 원문 번역본: [DaqPrepareDownload — 원문 충실 번역](../../docs-full-ko/PsychHardware/DaqPrepareDownload.md)

`DaqWriteCode`로 펌웨어 코드를 전송하기 전에 USB Daq 장치를 프로그램 메모리 업데이트 모드로 전환하는 저수준 함수입니다.

## 자주 쓰는 예시

```matlab
daqDevice = DaqFind;
err = DaqPrepareDownload(daqDevice, 1);    % 코드 업데이트 모드 진입
status = DaqGetStatus(daqDevice);          % status.program == 1 확인
err = DaqPrepareDownload(daqDevice, 0);    % USB-1608FS 업데이트 모드 해제
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `DeviceIndex` | `PsychHID('Devices')` 기준 Daq 장치(인터페이스 0) 인덱스 | 필수 |
| `ProgramModeFlag` | `1`(또는 생략)=코드 업데이트 모드 진입, `0`=업데이트 모드 해제(USB-1608FS) | `1` |

## 주의할 점

- 코드 업데이트 모드에 진입하지 않은 상태에서 `DaqWriteCode`를 호출하면 명령이 무시됩니다.
- USB-1208FS 펌웨어 매뉴얼에는 코드 업데이트 모드 지속 시간과 해제 절차가 명시되어 있지 않으므로, `DaqGetStatus`의 `status.program` 필드로 현재 모드를 확인합니다.

---
<sub>출처: [psychtoolbox.org/docs/DaqPrepareDownload](https://psychtoolbox.org/docs/DaqPrepareDownload) · 확인: 2026-12-23 · 관련: [DaqWriteCode](DaqWriteCode.md), [DaqGetStatus](DaqGetStatus.md), [Daq](Daq.md), [DaqTest](../PsychTests/DaqTest.md)</sub>
