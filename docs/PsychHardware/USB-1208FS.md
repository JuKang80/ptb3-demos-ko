# USB-1208FS — Daq 폴더 지원 USB-1208FS 데이터 수집 장치

`PsychHardware`의 `Daq` 툴박스가 기본 대상으로 지원하는 Measurement Computing USB-1208FS USB 데이터 수집(DAQ) 장치 항목입니다.

## 자주 쓰는 예시

```matlab
daqIndex = DaqDeviceIndex;
DaqDConfigPort(daqIndex, 0, 0);   % 포트 A를 출력 모드로 설정
DaqDOut(daqIndex, 0, 255);        % 디지털 출력 전송
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(하드웨어 장치 항목)* | 별도 함수가 아니며 `Daq` 폴더의 아날로그·디지털 입출력 함수로 제어 | — |

## 주의할 점

- 아날로그·디지털 입출력 및 포트 구성 방법은 `Daq`, `DaqAIn`, `DaqAOut`, `DaqDIn`, `DaqDOut` 문서를 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychHardware](https://psychtoolbox.org/docs/PsychHardware) · 확인: 2026-12-26 · 관련: [Daq](Daq.md), [DaqDeviceIndex](DaqDeviceIndex.md), [USB-1408FS](USB-1408FS.md), [USB-1608FS](USB-1608FS.md)</sub>
