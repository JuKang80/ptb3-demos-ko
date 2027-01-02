# OpenGL4MatlabDemos — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/OpenGL4MatlabDemos
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [OpenGL4MatlabDemos — MATLAB OpenGL 3D 자극 데모 모음](../../docs/PsychDemos/OpenGL4MatlabDemos.md)

---

##### > Psychtoolbox > PsychDemos > OpenGL4MatlabDemos

`OpenGL4MatlabDemos`

이 폴더에는 3D 자극을 생성하거나 기타 화려한 작업들(fancy things™)을 수행하기 위해 MATLAB에서 OpenGL을 직접 사용하는 방법을 시연하는 M-파일들이 들어 있습니다.

이 데모들은 전반적으로 베타 수준이며 다소 거칠 수 있으니 행운을 빕니다!

- `CylinderAnnulusOpenGLDemo`: MATLAB 스크립트에서 OpenGL 명령을 사용해 2D 이미지를 3D 원통형 투영면(cylindrical projection surface)에 매핑합니다.
- `DrawDots3DDemo`: 3D 점 그리기를 위한 `moglDrawDots3D` 명령과, 3D 점 애니메이션을 위한 고속 GLSL 정점 셰이딩(vertex shading) 사용법을 시연합니다.
- `FDFDemo`: `moglFDF()`를 통해 렌더링되는 "무형태 점장(formless dot field)" 운동 기반 구조(structure from motion) 자극 데모입니다.
- `GLSLDemo`: GLSL OpenGL Shading Language 사용법을 시연합니다.
- `MinimalisticOpenGLDemo`: 입문용으로 좋은 예제입니다. 먼저 간단한 조명을 적용한 단순 장면을 그린 다음, 회전하는 지구본의 간단한 애니메이션을 그려 기본적인 텍스처 매핑 사용법을 보여 줍니다.
- `MorphDemo`: 파일 시스템에서 미리 제작된 3D 객체를 불러와 Psychtoolbox 함수 `moglmorpher()`로 서로 모핑하는 방법을 보여 주는 데모입니다. Psychtoolbox는 표준 3D 소프트웨어로 제작할 수 있는 간단한 Alias-Wavefront OBJ 파일을 불러올 수 있습니다.
- `MorphTextureDemo`: `MorphDemo`와 같지만 GPU 가속 텍스처 모핑도 함께 수행합니다.
- `ShepardZoomDemo`: 셰퍼드 톤 착시(Shepard tone illusion)의 시각 버전입니다.
- `SpinningCubeDemo`: `UtahTeapotDemo`를 확장하여 텍스처 매핑을 소개합니다.
- `SpinningMovieCube`: `SpinningCubeDemo`를 확장하여 큐브 각 면에서 Quicktime 동영상 파일을 재생하며, Psychtoolbox와 MATLAB OpenGL 간 텍스처 교환을 시연합니다.
- `SuperShapeDemo`: OpenGL에서 이른바 SuperShapes를 렌더링합니다.
- `UtahTeapotDemo`: 회전하는 3D 주전자(teapot)를 그리며 조명, 카메라, 기하(geometry)의 기본 설정을 시연합니다.
- `VRHMDDemo1`: 진정한 몰입감을 위해 3D 렌더링 장면을 VR HMD 헤드셋에 표시합니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/OpenGL4MatlabDemos/Contents.m`
