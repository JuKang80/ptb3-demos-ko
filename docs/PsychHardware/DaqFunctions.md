# DaqFunctions — Daq 툴박스 함수 목록

> 📘 원문 번역본: [DaqFunctions — 원문 충실 번역](../../docs-full-ko/PsychHardware/DaqFunctions.md)

Measurement Computing USB 데이터 수집 장치를 제어하는 Daq 툴박스의 전체 함수를 아날로그·디지털·제어·메모리 영역별로 정리한 안내 문서입니다.

## 자주 쓰는 예시

```matlab
help DaqFunctions                   % 명령 창에 Daq 함수 목록 출력
daqDevice = DaqFind;                % 단일 장치 인덱스 조회
DaqDConfigPort(daqDevice, 0, 0);    % 디지털 포트 A 출력 설정
DaqDOut(daqDevice, 0, 1);           % 트리거 비트 출력
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(함수 목록 개요)* | 아날로그(`DaqAIn`, `DaqAInScan*`, `DaqAOut*`, `DaqALoadQueue`), 디지털(`DaqDConfigPort*`, `DaqDIn`, `DaqDOut`, `DaqDReadBit`, `DaqDWriteBit`), 제어(`DaqDeviceIndex`, `DaqFind`, `DaqBlinkLED`, `DaqCInit`/`DaqCIn`, `DaqGetAll`, `DaqGetStatus`, `DaqReset`, `DaqSetCal`, `DaqCalibrateAIn`, `DaqSetSync`, `DaqSetTrigger`), 메모리(`DaqMemRead`/`Write`, `DaqReadCode`/`WriteCode`, `DaqPrepareDownload`, `DaqWriteSerialNumber`) | — |

## 주의할 점

- 아날로그 출력(`DaqAOut*`)과 `DaqGetAll`은 USB-1208FS 중심 기능이며, 비트 단위 DIO(`DaqDConfigPortBit`, `DaqDReadBit`, `DaqDWriteBit`)와 `DaqCalibrateAIn`은 USB-1608FS 전용입니다.
- 각 함수의 모델별 상세 호환 여부와 호출 시그니처 요약은 `DaqCalls` 문서에서 함께 확인할 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/DaqFunctions](https://psychtoolbox.org/docs/DaqFunctions) · 확인: 2026-12-23 · 관련: [Daq](Daq.md), [DaqCalls](DaqCalls.md), [DaqCodes](DaqCodes.md), [DaqPins](DaqPins.md), [DaqDeviceIndex](DaqDeviceIndex.md), [DaqTest](../PsychTests/DaqTest.md)</sub>
