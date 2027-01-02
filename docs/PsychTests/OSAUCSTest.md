# OSAUCSTest — OSA UCS 색공간 변환 루틴 테스트

> 📘 원문 번역본: [OSAUCSTest — 원문 충실 번역](../../docs-full-ko/PsychTests/OSAUCSTest.md)

CIE XYZ 색공간과 OSA UCS(`Ljg`) 좌표계 사이의 순방향(`XYZToLjg`)·역방향(`LjgToXYZ`) 변환 루틴이 기준 표 값과 일치하는지 확인하는 테스트 스크립트입니다.

## 자주 쓰는 예시

```matlab
OSAUCSTest;  % 기준 xyY·Ljg 쌍으로 순방향·역방향 OSA UCS 변환 결과 출력
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(인자 없음)* | 스크립트 형태로 실행되며 별도 입력 인자를 받지 않음 | — |

## 주의할 점

- Wyszecki & Stiles 표(`Table I(6.6.4)`)와 MacAdam(1978) 기준 좌표 쌍을 사용해 `XYZToLjg` 및 `LjgToXYZ` 결과를 계산하고 명령 창에 출력합니다.
- 스크립트 실행 시 `xyY`, `Ljg`, `XYZ`, `Ljg_got`, `XYZ_got` 등의 변수가 현재 작업 공간에 생성됩니다.
- 파일 위치는 `Psychtoolbox/PsychTests/OSAUCSTest.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/OSAUCSTest](https://psychtoolbox.org/docs/OSAUCSTest) · 확인: 2026-12-26 · 관련: [LabLuvTest](LabLuvTest.md), [CIEXYZPhysTest](CIEXYZPhysTest.md), [PTBAndIsetbioColorimetryTest](PTBAndIsetbioColorimetryTest.md)</sub>
