# DaqGetStatus — Daq 장치 현재 상태 조회

> 📘 원문 번역본: [DaqGetStatus — 원문 충실 번역](../../docs-full-ko/PsychHardware/DaqGetStatus.md)

USB-1208FS 등 Daq 장치의 동기화 모드, 외부 트리거 에지, 프로그램 메모리 업데이트 모드 상태를 구조체로 읽어 반환하는 함수입니다.

## 자주 쓰는 예시

```matlab
daqDevice = DaqFind;
status = DaqGetStatus(daqDevice);   % 장치 상태 구조체 조회
disp([status.master, status.rising, status.program]);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `DeviceIndex` | `PsychHID('Devices')` 기준 Daq 장치(인터페이스 0) 인덱스 | 필수 |
| `status` *(반환)* | `master`(`0`=동기 슬레이브, `1`=마스터), `rising`(`0`=하강 에지, `1`=상승 에지 트리거), `program`(`1`=코드 업데이트 모드) | — |

## 주의할 점

- `DaqSetSync`, `DaqSetTrigger`, `DaqPrepareDownload`로 장치 설정을 바꾼 뒤 실제로 반영되었는지 확인할 때 유용합니다.
- 특히 `DaqPrepareDownload`로 진입한 코드 업데이트 모드의 활성 여부는 `status.program` 필드로 확인합니다.

---
<sub>출처: [psychtoolbox.org/docs/DaqGetStatus](https://psychtoolbox.org/docs/DaqGetStatus) · 확인: 2026-12-23 · 관련: [Daq](Daq.md), [DaqFunctions](DaqFunctions.md), [DaqSetSync](DaqSetSync.md), [DaqSetTrigger](DaqSetTrigger.md), [DaqPrepareDownload](DaqPrepareDownload.md), [DaqTest](../PsychTests/DaqTest.md)</sub>
