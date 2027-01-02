# GazeContingentTutorial — 시선 연동 알파 블렌딩 튜토리얼

> 📘 원문 번역본: [GazeContingentTutorial — 원문 충실 번역](../../docs-full-ko/PsychDemos/GazeContingentTutorial.md)

입력 이미지에서 중심와(fovea)용과 주변부(periphery)용 두 이미지를 만들고, 마우스 위치로 시뮬레이션한 시선 중심에 가우시안 마스크를 씌워 OpenGL 알파 블렌딩으로 합성하는 튜토리얼 데모입니다.

## 자주 쓰는 예시

```matlab
GazeContingentTutorial;          % 기본값(주변부 흑백, 반경 200px)으로 실행
GazeContingentTutorial(2, 150);  % 주변부 블러 모드, 가우시안 마스크 반경 150px
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `mode` | 합성 모드(`1`: 주변부 흑백, `2`: 주변부 블러, `3`: 중심와 색 반전, `4`: 블렌딩 검증용 동일 이미지) | `1` |
| `ms` | 가우시안 마스크 반경(마스크 크기는 `2*ms+1` 픽셀) | `200` |
| `myimgfile` | 사용할 이미지 파일 경로 문자열 | 기본 데모 토끼 이미지 |

## 주의할 점

- `PsychDefaultSetup(2)`와 `PsychImaging('OpenWindow', ...)`를 사용해 0.0~1.0 정규화 색상 범위로 동작하도록 정리된 학습용 코드입니다.
- 실행 중 `Priority(MaxPriority(window))`로 우선순위를 높여 부드럽게 그리며, 키 입력이나 마우스 클릭 시 종료하고 커서와 우선순위를 복구합니다.
- VR HMD 아이트래커 연동이 필요하면 `GazeContingentDemo`를 참고합니다. 파일 위치는 `Psychtoolbox/PsychDemos/PsychTutorials/GazeContingentTutorial.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/GazeContingentTutorial](https://psychtoolbox.org/docs/GazeContingentTutorial) · 확인: 2026-12-26 · 관련: [GazeContingentDemo](GazeContingentDemo.md), [BubbleDemo](BubbleDemo.md), [DriftDemo](DriftDemo.md), [BlendFunction](../Screen/BlendFunction.md)</sub>
