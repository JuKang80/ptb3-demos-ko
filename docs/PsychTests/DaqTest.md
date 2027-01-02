# DaqTest — USB-1208FS Daq Toolbox 종합 평가 테스트

> 📘 원문 번역본: [DaqTest — 원문 충실 번역](../../docs-full-ko/PsychTests/DaqTest.md)

Measurement Computing USB-1208FS USB 데이터 수집 장치(DAQ)와 통신하는 Daq Toolbox 및 펌웨어의 전체 기능을 점검하는 테스트 함수입니다.

## 자주 쓰는 예시

```matlab
DaqTest;  % 연결된 USB-1208FS 장치의 전체 펌웨어 기능 테스트 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(인자 없음)* | 별도 입력 인자 없이 연결된 USB-1208FS 장치를 자동 탐색해 테스트 실행 | — |

## 주의할 점

- 대상 장치인 USB-1208FS는 USB 전원으로 동작하며 12비트 아날로그 입력 8채널·출력 2채널과 디지털 입출력 16라인을 제공합니다(이론상 최대 50 kHz, 문서 기준 실측 2 kHz). Daq Toolbox는 `PsychHID` 확장을 통해 이 장치를 제어합니다.
- 위험할 수 있는 일부 테스트는 기본적으로 꺼져 있으며, 필요한 경우 스크립트 내부에서 직접 켜서 실행할 수 있습니다.
- USB 케이블을 뽑았다가 다시 꽂은 뒤 `PsychHID`가 응답하지 않으면 MATLAB을 완전히 종료하고 재시작해야 통신이 안정적으로 복원됩니다. 파일 위치는 `Psychtoolbox/PsychTests/DaqTest.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/DaqTest](https://psychtoolbox.org/docs/DaqTest) · 확인: 2026-12-25 · 관련: [Daq](../PsychHardware/Daq.md), [DaqFunctions](../PsychHardware/DaqFunctions.md), [DaqPins](../PsychHardware/DaqPins.md), [PsychHID](../PsychHardware/PsychHID.md)</sub>
