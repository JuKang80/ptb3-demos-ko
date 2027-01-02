# DotDemo — Screen('DrawDots') 점 움직임 기본 데모

> 📘 원문 번역본: [DotDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/DotDemo.md)

`Screen('DrawDots')`로 원형 고리 영역 안의 수많은 점이 움직이는 애니메이션을 그리는 점 운동 데모입니다. `showSprites` 옵션을 바꾸면 점 대신 스마일 `Texture` 스프라이트나 서브픽셀 위치의 사각형을 그려 부드러운 안티앨리어싱 효과를 확인할 수 있습니다.

## 자주 쓰는 예시

```matlab
DotDemo;          % 기본 점 애니메이션 (매 주사 간격마다 갱신)
DotDemo(1, 1);    % 점 대신 스마일 스프라이트 Texture 표시
DotDemo(2, 2);    % 텍스처 사각형을 2 프레임 간격마다 갱신
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `showSprites` | 그리기 모드 (`0`: 점, `1`: 스마일 스프라이트 `Texture`, `2`: 서브픽셀 위치 텍스처 사각형) | `0` |
| `waitframes` | 점 필드를 갱신하기 전 각 이미지를 유지할 모니터 주사 간격 수 | `1` |

## 주의할 점

- `showSprites`가 `0`이 아닐 때는 부드러운 서브픽셀 움직임을 잘 관찰할 수 있도록 애니메이션 속도가 자동으로 느려집니다.
- 일부 구형 macOS 환경(예: NVIDIA GeForce 7xxx + macOS 10.6.3)에서는 OS 버그로 점 그리기가 깨질 수 있으므로 `help ScreenDrawDots`의 우회 방법을 확인해야 합니다.
- 아무 키나 마우스 클릭으로 종료하며 최대 1000회 다시 그리기 후 자동 종료됩니다. 파일 위치는 `Psychtoolbox/PsychDemos/DotDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/DotDemo](https://psychtoolbox.org/docs/DotDemo) · 확인: 2026-12-26 · 관련: [DotDemoStencil](DotDemoStencil.md), [DotRotDemo](DotRotDemo.md), [DrawDots](../Screen/DrawDots.md)</sub>
