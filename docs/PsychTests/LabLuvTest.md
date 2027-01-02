# LabLuvTest — CIELAB·CIELUV 색공간 변환 검증 테스트

> 📘 원문 번역본: [LabLuvTest — 원문 충실 번역](../../docs-full-ko/PsychTests/LabLuvTest.md)

CIE XYZ 색좌표를 CIELAB 및 CIELUV 색공간으로 왕복 변환(`XYZToLab`/`LabToXYZ`, `XYZToLuv`/`LuvToXYZ`)했을 때 반올림 오차 범위 내에서 정확히 복원되는지 확인하는 테스트 스크립트입니다.

## 자주 쓰는 예시

```matlab
LabLuvTest;  % 인자 없이 스크립트로 실행해 CIELAB·CIELUV 왕복 변환 오차 출력
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(인자 없음)* | 스크립트 형태로 실행되며 별도 입력 인자를 받지 않음 | — |

## 주의할 점

- 테스트용 XYZ 행렬과 백색점(`white`)을 정의한 뒤 CIELUV·CIELAB 왕복 변환 결과를 원본 XYZ와 비교해 `1e-12` 스케일 정수 오차가 모두 0인지 명령 창에 출력합니다.
- 별도 화면 창이나 외부 장치 없이 MATLAB/Octave 명령 창에서 즉시 실행할 수 있습니다. 파일 위치는 `Psychtoolbox/PsychTests/LabLuvTest.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/LabLuvTest](https://psychtoolbox.org/docs/LabLuvTest) · 확인: 2026-12-26 · 관련: [CIEXYZPhysTest](CIEXYZPhysTest.md), [CIEConeFundamentalsTest](CIEConeFundamentalsTest.md), [PTBAndIsetbioColorimetryTest](PTBAndIsetbioColorimetryTest.md)</sub>
