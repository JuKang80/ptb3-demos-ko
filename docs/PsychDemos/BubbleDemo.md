# BubbleDemo — 시선 중심 버블 디스플레이 데모

> 📘 원문 번역본: [BubbleDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/BubbleDemo.md)

OpenGL Alpha 블렌딩과 공간 가우시안 가중 마스크(`Aperture`)를 사용해 응시 영역(중심와) 이미지와 주변부 이미지를 GPU에서 부드럽게 합성하는 버블 디스플레이 데모입니다.

## 자주 쓰는 예시

```matlab
BubbleDemo;                             % 기본 모드(중심 컬러·주변 흑백), 마스크 반지름 200픽셀 실행
BubbleDemo(2, 150);                     % 중심 원본·주변 블러 모드, 마스크 반지름 150픽셀 실행
BubbleDemo(1, 200, 'myScene.jpg');      % 사용자 지정 이미지 파일로 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `mode` | 중심와·주변부 이미지 조합 모드 (`1`: 중심 컬러/주변 흑백, `2`: 중심 원본/주변 블러, `3`: 중심 색 반전/주변 원본, `4`: 동일 이미지 블렌딩 검증용) | `1` |
| `ms` | 가우시안 `Aperture` 마스크 반지름(픽셀, 전체 마스크 크기 `2*ms x 2*ms`) | `200` |
| `myimgfile` | 표시할 입력 이미지 파일 경로 | 기본 데모 이미지 (`konijntjes1024x768.jpg`) |

## 주의할 점

- OpenGL 기반 Psychtoolbox 환경(`AssertOpenGL`)이 필요하며, 입력 이미지가 화면 해상도보다 크면 자동 축소 없이 화면 크기에 맞춰 잘립니다.
- 실행 중 키 입력이나 마우스 클릭으로 종료하며, 파일 위치는 `Psychtoolbox/PsychDemos/BubbleDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/BubbleDemo](https://psychtoolbox.org/docs/BubbleDemo) · 확인: 2026-12-26 · 관련: [AlphaImageDemo](AlphaImageDemo.md), [BlurredMipmapDemo](BlurredMipmapDemo.md), [DriftDemo](DriftDemo.md), [BlendFunction](../Screen/BlendFunction.md)</sub>
