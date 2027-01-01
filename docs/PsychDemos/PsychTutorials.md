# PsychTutorials — 특정 효과 구현 튜토리얼 모음

Psychtoolbox에서 특정 시각 효과와 자극 제시 기법을 구현하는 방법을 다루는 `PsychDemos` 하위 튜토리얼 폴더입니다. 직접 호출하는 함수가 아니며, Alpha 블렌딩·이동 격자·시선 연동 자극 등 개별 튜토리얼 스크립트를 모아 둡니다.

## 자주 쓰는 예시

```matlab
help PsychTutorials;                             % 튜토리얼 폴더 도움말 확인
DriftingMaskedGratingTutorial;                   % 이동하는 마스크 격자 튜토리얼 실행
AdditiveBlendingForLinearSuperpositionTutorial;  % 선형 중첩 Alpha 블렌딩 튜토리얼 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(함수 아님)* | 특정 효과 구현 튜토리얼 `.m` 파일이 들어 있는 하위 폴더로 직접 호출하는 함수가 아님 | — |

## 주의할 점

- 공식 문서 사이트에 `PsychTutorials` 단독 페이지는 없으며 `PsychDemos` 목록 설명을 기준으로 정리했습니다.
- 대표 튜토리얼은 `AdditiveBlendingForLinearSuperpositionTutorial`, `DriftingMaskedGratingTutorial`, `GazeContingentTutorial`, `ImageMixingTutorial` 등이며, 전체 파일 목록은 로컬 `Psychtoolbox/PsychDemos/PsychTutorials/` 폴더에서 확인합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychDemos](https://psychtoolbox.org/docs/PsychDemos) (PsychTutorials 단독 404·목록 설명 기준) · 확인: 2026-12-26 · 관련: [AdditiveBlendingForLinearSuperpositionTutorial](AdditiveBlendingForLinearSuperpositionTutorial.md), [DriftingMaskedGratingTutorial](DriftingMaskedGratingTutorial.md), [GazeContingentTutorial](GazeContingentTutorial.md), [ImageMixingTutorial](ImageMixingTutorial.md)</sub>
