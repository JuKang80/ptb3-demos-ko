# GLSLDemo — GLSL OpenGL 셰이딩 언어 입문 데모

> 📘 원문 번역본: [GLSLDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/GLSLDemo.md)

Psychtoolbox에서 OpenGL 셰이딩 언어(GLSL)로 작성한 버텍스·프래그먼트 셰이더를 불러와 3D 객체에 적용하는 방법을 보여 줍니다. C 문법과 유사한 셰이더 코드를 GPU에서 직접 실행해 조명 모델이나 실시간 이미지 처리를 구현할 수 있습니다.

## 자주 쓰는 예시

```matlab
GLSLDemo;  % 여러 셰이더와 3D 객체를 전환하며 시각 효과 확인
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `(없음)` | 입력 인자 없이 실행하는 데모 함수 | — |

## 주의할 점

- 실행 중 `n` 키로 객체를 전환하고 `SPACE` 키로 셰이더를 전환하며, 그 밖의 아무 키나 누르면 종료합니다.
- 그래픽 카드가 버텍스·프래그먼트 셰이더를 지원해야 하며, 미지원 GPU에서는 `AssertGLSL` 단계에서 중단되거나 일부 셰이더가 정상 동작하지 않을 수 있습니다.
- 초기 베타 성격의 입문 데모로, 파일 위치는 `Psychtoolbox/PsychDemos/OpenGL4MatlabDemos/GLSLDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/GLSLDemo](https://psychtoolbox.org/docs/GLSLDemo) · 확인: 2026-12-26 · 관련: [OpenGL4MatlabDemos](OpenGL4MatlabDemos.md), [MinimalisticOpenGLDemo](MinimalisticOpenGLDemo.md), [BeginOpenGL](../Screen/BeginOpenGL.md), [EndOpenGL](../Screen/EndOpenGL.md)</sub>
