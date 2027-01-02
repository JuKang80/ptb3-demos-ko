# PTBAndIsetbioColorimetryTest — PTB와 isetbio 색채 계산 비교 테스트

> 📘 원문 번역본: [PTBAndIsetbioColorimetryTest — 원문 충실 번역](../../docs-full-ko/PsychTests/PTBAndIsetbioColorimetryTest.md)

Psychtoolbox와 `isetbio`(Wandell 연구팀 개발)에 각각 구현된 색채 계산(colorimetry) 루틴의 출력값을 항목별로 비교·검증하는 테스트 스크립트입니다.

## 자주 쓰는 예시

```matlab
PTBAndIsetbioColorimetryTest;  % 경로에 isetbio가 있을 때 전체 색채 비교 셀 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(인자 없음)* | 스크립트 형태로 실행되며 코드 셀(cell) 단위로 각 색채 루틴을 순차 비교 | — |

## 주의할 점

- 실행 전에 `isetbio`(또는 상용 `iset`)가 MATLAB 경로(`path`)에 추가되어 있어야 합니다.
- 각 비교 항목이 코드 셀(cell)로 나뉘어 있어 MATLAB 편집기에서 필요한 색채 변환 항목만 골라 실행할 수도 있습니다.
- `isetbio`의 `ieXYZ2LAB`/`ieLAB2XYZ` 등 갱신된 함수명을 기준으로 비교하며, Brainard와 Wandell 연구팀이 완전히 독립적인 구현 출처는 아니라는 점을 참고합니다. 파일 위치는 `Psychtoolbox/PsychTests/PTBAndIsetbioColorimetryTest.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/PTBAndIsetbioColorimetryTest](https://psychtoolbox.org/docs/PTBAndIsetbioColorimetryTest) · 확인: 2026-12-26 · 관련: [CIEConeFundamentalsTest](CIEConeFundamentalsTest.md), [FitConeFundamentalsTest](FitConeFundamentalsTest.md), [LabLuvTest](LabLuvTest.md)</sub>
