# USB-1024LS — Daq 폴더 호환 후보 USB-1024LS 장치

`PsychHardware`의 `Daq` 툴박스에서 제어 가능성으로 언급되는 Measurement Computing USB-1024LS 디지털 I/O 장치 항목입니다.

## 자주 쓰는 예시

```matlab
% Daq 장치 인덱스 검색으로 연결된 장치 확인
daqIndex = DaqDeviceIndex;
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(하드웨어 장치 항목)* | 별도 함수가 아니며 `Daq` 계열 함수로 제어 가능성 확인 | — |

## 주의할 점

- 공식 목록에서도 USB-1024LS는 동작이 검증되지 않은 후보 장치로 명시되므로 실제 실험 투입 전 `Daq` 함수 동작을 직접 점검해야 합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychHardware](https://psychtoolbox.org/docs/PsychHardware) · 확인: 2026-12-26 · 관련: [Daq](Daq.md), [DaqDeviceIndex](DaqDeviceIndex.md), [USB-1208FS](USB-1208FS.md)</sub>
