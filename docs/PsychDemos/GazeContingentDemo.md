# GazeContingentDemo — 시선 연동 중심와·주변부 합성 데모

> 📘 원문 번역본: [GazeContingentDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/GazeContingentDemo.md)

입력 이미지로 중심와(fovea)용과 주변부(periphery)용 두 이미지를 만든 뒤, 시선 위치에 맞춘 가우시안 가중치 마스크(조리개)로 OpenGL 알파 블렌딩 합성하는 시선 연동(gaze-contingent) 데모입니다.

## 자주 쓰는 예시

```matlab
GazeContingentDemo;           % 기본값(주변부 흑백, 반경 200px, 마우스 시뮬레이션)
GazeContingentDemo(2, 150);   % 주변부 블러 모드, 마스크 반경 150px로 실행
GazeContingentDemo(1, 200, [], 1); % VR HMD 출력 및 지원 아이트래커 시선 추적 사용
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `mode` | 합성 모드(`1`: 주변부 흑백, `2`: 주변부 블러, `3`: 중심와 색 반전, `4`: 동일 이미지 검증 테스트) | `1` |
| `ms` | 가우시안 마스크 반경(마스크 크기는 `2*ms+1` 픽셀) | `200` |
| `myimgfile` | 사용할 이미지 파일 경로 문자열 | 기본 데모 토끼 이미지 |
| `usehmd` | `1`이면 VR HMD로 출력하고 지원 시 HMD 아이트래커 시선 좌표 사용 | `0` |

## 주의할 점

- 두 이미지의 공간 가우시안 블렌딩은 그래픽 하드웨어의 OpenGL 알파 블렌딩으로 실시간 처리됩니다.
- `usehmd=1`로 실행했는데 연결된 VR HMD가 감지되지 않으면 데모가 즉시 종료합니다.
- 키 입력이나 마우스 클릭으로 종료합니다. 파일 위치는 `Psychtoolbox/PsychDemos/GazeContingentDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/GazeContingentDemo](https://psychtoolbox.org/docs/GazeContingentDemo) · 확인: 2026-12-26 · 관련: [GazeContingentTutorial](GazeContingentTutorial.md), [BubbleDemo](BubbleDemo.md), [DriftDemo](DriftDemo.md), [BlendFunction](../Screen/BlendFunction.md)</sub>
