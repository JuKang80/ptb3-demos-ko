# USB-1408FS — Daq 폴더 지원 USB-1408FS 데이터 수집 장치

`PsychHardware`의 `Daq` 툴박스가 USB-1208FS와 함께 지원하는 Measurement Computing USB-1408FS 데이터 수집 장치 항목입니다.

## 자주 쓰는 예시

```matlab
daqIndex = DaqDeviceIndex;
voltages = DaqAIn(daqIndex, 0, 1);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(하드웨어 장치 항목)* | 별도 함수가 아니며 `Daq` 폴더의 입출력 함수로 제어 | — |

## 주의할 점

- 장치 검색과 채널·이득(range) 설정은 `DaqDeviceIndex` 및 `Daq` 하위 함수 문서를 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychHardware](https://psychtoolbox.org/docs/PsychHardware) · 확인: 2026-12-26 · 관련: [Daq](Daq.md), [DaqDeviceIndex](DaqDeviceIndex.md), [USB-1208FS](USB-1208FS.md), [USB-1608FS](USB-1608FS.md)</sub>
