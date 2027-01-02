# ShepardZoomDemo — 시각 셰퍼드 톤 무한 줌 착시 데모

> 📘 원문 번역본: [ShepardZoomDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/ShepardZoomDemo.md)

셰퍼드 톤(Shepard tone) 착시의 시각 버전을 OpenGL로 구현한 데모입니다. "Spectral Texturing" 기법으로 여러 텍스처를 Alpha 블렌딩해 끊임없이 확대되는 무한 줌 착시를 생성합니다.

## 자주 쓰는 예시

```matlab
ShepardZoomDemo;  % OpenGL Spectral Texturing 무한 줌 착시 데모 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(인자 없음)* | 호출 인자 없이 시각 셰퍼드 줌 착시 실행 | — |

## 주의할 점

- "Spectral Texturing" 기법은 SIGGRAPH 2003 스케치로 발표되고 VSS 데모 나이트 2004에서 시연되었으며, Daniel Berger(2003)의 원 코드를 Mario Kleiner(2006)가 Psychtoolbox 환경에 맞게 다듬었습니다.
- 이 자극을 실제 실험에 활용할 때는 원저자 Daniel Berger에게 사용 내용을 알려 달라고 안내합니다. 파일 위치는 `Psychtoolbox/PsychDemos/OpenGL4MatlabDemos/ShepardZoomDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/ShepardZoomDemo](https://psychtoolbox.org/docs/ShepardZoomDemo) · 확인: 2026-12-26 · 관련: [OpenGL4MatlabDemos](OpenGL4MatlabDemos.md), [MinimalisticOpenGLDemo](MinimalisticOpenGLDemo.md)</sub>
