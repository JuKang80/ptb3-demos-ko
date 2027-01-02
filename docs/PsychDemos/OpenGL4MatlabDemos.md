# OpenGL4MatlabDemos — MATLAB OpenGL 3D 자극 데모 모음

> 📘 원문 번역본: [OpenGL4MatlabDemos — 원문 충실 번역](../../docs-full-ko/PsychDemos/OpenGL4MatlabDemos.md)

MATLAB에서 OpenGL 명령을 직접 호출해 3D 자극과 셰이더 효과를 렌더링하는 `PsychDemos` 하위 폴더 개요(`Contents.m`)입니다. 직접 호출하는 함수가 아니며 입문용 3D 렌더링, 3D 점 애니메이션, GLSL 셰이더, 3D 메쉬 모핑, VR HMD 출력 등 13개 데모를 안내합니다.

## 자주 쓰는 예시

```matlab
help OpenGL4MatlabDemos;  % 수록된 OpenGL 3D 데모 목록 확인
MinimalisticOpenGLDemo;   % 3D 조명·텍스처 매핑 입문 데모 실행
UtahTeapotDemo;           % 회전하는 3D 주전자 기본 데모 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(함수 아님)* | MATLAB OpenGL 데모 `.m` 파일이 들어 있는 폴더 개요(`Contents.m`)로 직접 호출하는 함수가 아님 | — |

## 주의할 점

- 수록 데모는 `MinimalisticOpenGLDemo`(입문용 조명·지구본 텍스처), `UtahTeapotDemo`(3D 주전자 기본), `SpinningCubeDemo`(큐브 텍스처 매핑), `SpinningMovieCube`(큐브 면 동영상 재생 및 PTB-OpenGL 텍스처 교환), `CylinderAnnulusOpenGLDemo`(2D 이미지를 3D 원통 투영), `DrawDots3DDemo`(`moglDrawDots3D` + GLSL 3D 점 애니메이션), `FDFDemo`(`moglFDF` 무정형 점장 운동 자극), `GLSLDemo`(GLSL 셰이딩), `MorphDemo`/`MorphTextureDemo`(OBJ 불러오기 및 `moglmorpher` 3D·GPU 텍스처 모핑), `ShepardZoomDemo`(시각 셰퍼드 톤 착시), `SuperShapeDemo`(SuperShapes 렌더링), `VRHMDDemo1`(VR HMD 3D 출력)입니다.
- 수록 데모들은 전반적으로 베타 수준이며 거친 예제 코드를 포함하고 있으므로 실제 실험에 적용하기 전 동작과 호환성을 점검합니다. 파일 위치는 `Psychtoolbox/PsychDemos/OpenGL4MatlabDemos/Contents.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/OpenGL4MatlabDemos](https://psychtoolbox.org/docs/OpenGL4MatlabDemos) · 확인: 2026-12-26 · 관련: [MinimalisticOpenGLDemo](MinimalisticOpenGLDemo.md), [UtahTeapotDemo](UtahTeapotDemo.md), [SpinningCubeDemo](SpinningCubeDemo.md), [SpinningMovieCube](SpinningMovieCube.md), [CylinderAnnulusOpenGLDemo](CylinderAnnulusOpenGLDemo.md), [DrawDots3DDemo](DrawDots3DDemo.md), [FDFDemo](FDFDemo.md), [GLSLDemo](GLSLDemo.md), [MorphDemo](MorphDemo.md), [MorphTextureDemo](MorphTextureDemo.md), [ShepardZoomDemo](ShepardZoomDemo.md), [SuperShapeDemo](SuperShapeDemo.md), [VRHMDDemo1](VRHMDDemo1.md)</sub>
