# CMCheckInit — 색 측정기(광도계·분광복사계) 초기화

> 📘 원문 번역본: [CMCheckInit — 원문 충실 번역](../../docs-full-ko/PsychHardware/CMCheckInit.md)

지정한 색 측정기(`meterType`)의 연결과 통신을 초기화하고, 실패 시 재시도 및 사용자 안내를 수행하는 공통 진입 함수입니다.

## 자주 쓰는 예시

```matlab
CMCheckInit;                      % 기본 측정기(1: PR-650) 초기화
CMCheckInit(4, '/dev/ttyUSB0');   % PR-655(4)를 지정 시리얼 포트로 초기화
CMCheckInit(7);                   % CRS ColorCal2(7) 초기화
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `meterType` | 측정기 번호 (`1`=PR650, `2`=CVI 미구현, `3`=CRS Colorimeter, `4`=PR655, `5`=PR670, `6`=PR705, `7`=CRS ColorCal2) | `1` (PR650) |
| `PortString` | PR 계열 측정기의 시리얼 또는 Serial-over-USB 포트 이름 | `CMPreferredPort.txt` 또는 내장 기본값 |

## 주의할 점

- 초기화에 성공하면 별도 출력 없이 조용히 반환되며, 실패하면 재시도 후 점검 안내를 출력합니다.
- PR 계열은 `PortString`을 생략할 때 MATLAB 경로의 `CMPreferredPort.txt`를 우선 참조하며, 보정 파일 `PRXXXPorts`가 존재하면 해당 설정(`PortString` 또는 `.in` 필드)이 최우선으로 적용됩니다.
- 측정이 끝나면 반드시 `CMClose(meterType)`으로 포트를 닫아야 다음 세션에서 포트 점유 충돌을 막을 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/CMCheckInit](https://psychtoolbox.org/docs/CMCheckInit) · 확인: 2026-12-23 · 관련: [CMClose](CMClose.md), [MeasSpd](MeasSpd.md), [MeasXYZ](MeasXYZ.md), [ColorCal2](ColorCal2.md), [FindSerialPort](FindSerialPort.md)</sub>
