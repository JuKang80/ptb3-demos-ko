# SuperShapeDemo — OpenGL 3D 슈퍼셰이프 데모

> 📘 원문 번역본: [SuperShapeDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/SuperShapeDemo.md)

Gielis(2003)의 슈퍼포뮬러(Superformula)로 3D 슈퍼셰이프 메시를 계산해 OpenGL로 렌더링하는 대화형 데모입니다. 커서 키로 회전하고 안내 키로 파라미터를 바꿀 수 있으며 `ESC`로 종료합니다.

## 자주 쓰는 예시

```matlab
SuperShapeDemo;  % 대화형 3D 슈퍼셰이프 OpenGL 데모 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(인자 없음)* | 호출 인자 없이 기본 슈퍼셰이프 데모 실행 | — |

## 주의할 점

- 슈퍼포뮬러에서 `m`은 대칭 수, `n1`은 모서리의 평평함·날카로움과 변의 볼록함, `n2`·`n3`는 형태가 단위 원에 내접·외접하는 정도를 결정합니다.
- 슈퍼셰이프 메시와 법선 벡터를 CPU에서 계산하므로 연산량이 많아 시간이 걸릴 수 있습니다. 렌더링을 대폭 가속하려면 대부분의 계산을 GPU의 GLSL 버텍스·지오메트리 셰이더로 옮겨야 합니다.
- 파일 위치는 `Psychtoolbox/PsychDemos/OpenGL4MatlabDemos/SuperShapeDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/SuperShapeDemo](https://psychtoolbox.org/docs/SuperShapeDemo) · 확인: 2026-12-26 · 관련: [OpenGL4MatlabDemos](OpenGL4MatlabDemos.md), [SpinningCubeDemo](SpinningCubeDemo.md), [UtahTeapotDemo](UtahTeapotDemo.md)</sub>
