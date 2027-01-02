# DotDemoStencil — 스텐실 버퍼를 적용한 점 움직임 데모

> 📘 원문 번역본: [DotDemoStencil — 원문 충실 번역](../../docs-full-ko/PsychDemos/DotDemoStencil.md)

`Screen('DrawDots')` 기반 점·스프라이트 애니메이션에 OpenGL 스텐실 버퍼(`GL.STENCIL_TEST`)를 결합해 영역 마스킹을 보여 주는 데모입니다.

## 자주 쓰는 예시

```matlab
DotDemoStencil;          % 스텐실 버퍼가 적용된 기본 점 애니메이션 실행
DotDemoStencil(1, 2);    % 스마일 스프라이트를 2 프레임 간격마다 갱신
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `showSprites` | 그리기 모드 (`0`: 점, `0` 이외의 값: 스마일 스프라이트 `Texture`) | `0` |
| `waitframes` | 점 필드를 갱신하기 전 각 이미지를 유지할 모니터 주사 간격 수 | `1` |

## 주의할 점

- 소스 코드 내부에서 `glEnable(GL.STENCIL_TEST)`와 `glStencilFunc`·`glStencilOp`을 사용해 점과 사각형 영역의 스텐실 마스크를 제어합니다.
- 일부 구형 macOS 환경에서는 OS 버그로 점 그리기가 깨질 수 있으므로 `help ScreenDrawDots`의 우회 방법을 확인해야 합니다.
- 아무 키나 마우스 클릭으로 종료하며 최대 1000회 다시 그리기 후 자동 종료됩니다. 파일 위치는 `Psychtoolbox/PsychDemos/DotDemoStencil.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/DotDemoStencil](https://psychtoolbox.org/docs/DotDemoStencil) · 확인: 2026-12-26 · 관련: [DotDemo](DotDemo.md), [DotRotDemo](DotRotDemo.md), [DrawDots](../Screen/DrawDots.md)</sub>
