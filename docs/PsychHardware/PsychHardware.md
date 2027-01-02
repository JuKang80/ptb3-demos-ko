# PsychHardware — 외부 하드웨어 제어 폴더 개요

> 📘 원문 번역본: [PsychHardware — 원문 충실 번역](../../docs-full-ko/PsychHardware/PsychHardware.md)

반응 박스, 색 측정기, 시선 추적기, EEG·DAQ 인터페이스, VR 헤드셋, 게임패드 등 외부 실험 장비를 감지하고 제어하는 Psychtoolbox 폴더입니다.

## 자주 쓰는 예시

```matlab
help PsychHardware                % 하드웨어 모듈 전체 목록 확인
devices = PsychHID('Devices');    % USB HID 장치 탐색
port = FindSerialPort();          % 시리얼 포트 자동 탐색
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(폴더 개요)* | 반응 박스(`CedrusResponseBox`, `CMUBox`, `PsychRTBox`, `FORP`), 색 측정(`MeasSpd`, `MeasXYZ`, `ColorCal2`, `OptiCAL`, `PR650~670Toolbox`), 입력·터치(`Gamepad`, `Get*Indices`), 범용 I/O(`PsychHID`, `IOPort`, `Daq`, `FindSerialPort`, `GetNTP`), 특수 장비(`Datapixx`, `EyelinkToolbox`, `NetStation`, `PsychPowerMate`, `PsychVRToolbox`, `PsychPhotodiode`), Linux X11 도구(`XOrgConfCreator`, `XOrgConfSelector`)로 구성 | — |

## 주의할 점

- 일반 키보드·마우스 입력 함수는 `PsychBasic` 폴더에 위치하며, 추가 USB 장치 지원 안내는 `https://psychtoolbox.org/usb.html`에서 확인합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychHardware](https://psychtoolbox.org/docs/PsychHardware) · 확인: 2026-12-23 · 관련: [PsychHID](PsychHID.md), [IOPort](IOPort.md), [CedrusResponseBox](CedrusResponseBox.md), [CMUBox](CMUBox.md), [EyelinkToolbox](EyelinkToolbox.md), [Datapixx](Datapixx.md), [NetStation](NetStation.md), [PsychVRToolbox](PsychVRToolbox.md)</sub>
