# DaqCalls — Daq 툴박스 전체 함수 호출 요약 및 모델 호환표

> 📘 원문 번역본: [DaqCalls — 원문 충실 번역](../../docs-full-ko/PsychHardware/DaqCalls.md)

Daq 툴박스의 아날로그·디지털·카운터·메모리 제어 함수 목록과 USB-1208FS·USB-1608FS 간 지원 여부를 한눈에 정리한 참고 문서입니다.

## 자주 쓰는 예시

```matlab
daqDevice = DaqFind;                    % 단일 Daq 장치 인덱스 조회
status = DaqGetStatus(daqDevice);       % 장치 상태 확인
voltage = DaqAIn(daqDevice, 8, 0);      % 아날로그 입력 읽기
portData = DaqDIn(daqDevice);           % 디지털 포트 읽기
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(참고 목록 문서)* | 아날로그(`DaqAIn*`, `DaqAOut*`, `DaqALoadQueue`), 디지털(`DaqDConfigPort*`, `DaqDIn`, `DaqDOut`, `DaqDReadBit`, `DaqDWriteBit`), 제어(`DaqFind`, `DaqBlinkLED`, `DaqCInit`/`DaqCIn`, `DaqGetStatus`, `DaqSetTrigger`), 메모리(`DaqMemRead`/`Write`) 함수군 정리 | — |

## 주의할 점

- `DaqAOut`, `DaqAOutScan`, `DaqAOutStop`, `DaqGetAll`은 USB-1608FS에서 동작하지 않으며, 반대로 `DaqDConfigPortBit`, `DaqDReadBit`, `DaqDWriteBit`, `DaqCalibrateAIn`은 USB-1608FS 전용입니다.
- `DaqWriteCode`와 `DaqWriteSerialNumber`는 펌웨어·일련번호를 직접 수정하는 저수준 명령이며 충분히 검증되지 않았으므로 일반 실험에서는 사용하지 않습니다.

---
<sub>출처: [psychtoolbox.org/docs/DaqCalls](https://psychtoolbox.org/docs/DaqCalls) · 확인: 2026-12-23 · 관련: [Daq](Daq.md), [DaqFunctions](DaqFunctions.md), [DaqCodes](DaqCodes.md), [DaqPins](DaqPins.md), [DaqHelp](DaqHelp.md)</sub>
