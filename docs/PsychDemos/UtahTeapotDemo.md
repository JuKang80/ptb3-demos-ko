# UtahTeapotDemo — MATLAB-OpenGL 3D 유타 주전자 데모

> 📘 원문 번역본: [UtahTeapotDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/UtahTeapotDemo.md)

MATLAB-OpenGL 툴박스와 Psychtoolbox를 함께 사용해 조명이 적용된 3D 유타 주전자(Utah Teapot)를 무작위로 회전시켜 그리는 기본 데모입니다. 아무 키나 누르면 종료합니다.

## 자주 쓰는 예시

```matlab
UtahTeapotDemo;  % 조명이 적용된 3D 회전 Utah Teapot 데모 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(인자 없음)* | 호출 인자 없이 기본 Utah Teapot 3D 데모 실행 | — |

## 주의할 점

- 스크립트 시작 시 `InitializeMatlabOpenGL(1)`로 3D OpenGL 지원을 활성화해야 하며, 온스크린·오프스크린 창에 OpenGL 3D 명령을 그리기 전후에 반드시 `Screen('BeginOpenGL', window)`와 `Screen('EndOpenGL', window)`를 호출해 표준 `Screen` 명령과 전환합니다.
- OpenGL 상수는 C 스타일(`GL_DEPTH_TEST`, 단일 M-파일·함수 내에서만 동작)과 MATLAB 구조체 스타일(`GL.DEPTH_TEST`, 하위 함수 상단에 `global GL GLU` 선언 필요) 두 가지 형식을 제공합니다.
- 복잡한 인자를 반환하는 일부 OpenGL 함수는 미구현 상태이며, C/C++ 컴파일 코드보다 MATLAB 호출 오버헤드로 성능이 낮을 수 있습니다. 파일 위치는 `Psychtoolbox/PsychDemos/OpenGL4MatlabDemos/UtahTeapotDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/UtahTeapotDemo](https://psychtoolbox.org/docs/UtahTeapotDemo) · 확인: 2026-12-26 · 관련: [BeginOpenGL](../Screen/BeginOpenGL.md), [EndOpenGL](../Screen/EndOpenGL.md), [SpinningCubeDemo](SpinningCubeDemo.md), [SuperShapeDemo](SuperShapeDemo.md), [OpenGL4MatlabDemos](OpenGL4MatlabDemos.md)</sub>
