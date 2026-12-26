# OpenGL4MatlabDemos — Matlab에서 OpenGL 직접 사용 데모 폴더

- 원문: https://psychtoolbox.org/docs/OpenGL4MatlabDemos
- 확인 날짜: 2026-12-26
- 번역 범위: 전문

Matlab에서 OpenGL을 직접 써서 3D 자극을 만들거나 그 밖의 fancy things(TM)를 하는 방법을 보여 주는 M-파일이 들어 있는 폴더예요. 데모가 모두 꽤 베타 수준이고 다소 거칠다고 원문이 밝히고 있어요.

목록은 이래요. CylinderAnnulusOpenGLDemo는 Matlab 스크립트에서 OpenGL 명령으로 2D 이미지를 3D 원통 투영 표면에 입혀요. DrawDots3DDemo는 moglDrawDots3D 명령으로 3D 점을 그리고 빠른 GLSL 버텍스 셰이딩으로 3D 점 애니메이션을 해요. FDFDemo는 moglFDF()로 렌더링하는 운동 자극의 "formless dot field" 구조 데모예요. GLSLDemo는 GLSL OpenGL 셰이딩 언어를 보여 줘요. MinimalisticOpenGLDemo는 입문용으로, 단순 조명의 장면을 먼저 그리고 텍스처 매핑을 보여 주는 회전하는 지구본 애니메이션을 이어서 그려요. MorphDemo는 파일시스템에서 미리 만든 3D 객체를 불러와 Psychtoolbox 함수 moglmorpher()로 서로 모핑하고, 일반 3D 소프트웨어로 만들 수 있는 단순한 Alias-Wavefront OBJ 파일을 불러올 수 있어요. MorphTextureDemo는 MorphDemo와 같지만 GPU 가속 텍스처 모핑이 더해져요. ShepardZoomDemo는 셰퍼드 톤 착시의 시각 버전이에요. SpinningCubeDemo는 UtahTeapotDemo를 확장해 텍스처 매핑을 도입하고, SpinningMovieCube는 SpinningCubeDemo를 확장해 큐브 면에서 Quicktime 동영상 파일을 재생하며 Psychtoolbox와 Matlab OpenGL 사이 텍스처 교환을 보여 줘요. SuperShapeDemo는 OpenGL로 이른바 SuperShapes를 렌더링해요. UtahTeapotDemo는 회전하는 3D 주전자를 그리며 조명·카메라·기하 설정의 기본을 보여 줘요. VRHMDDemo1은 VR HMD 헤드셋에 3D 렌더링 장면을 보여 줘 몰입감을 줘요.

파일 위치는 `Psychtoolbox/PsychDemos/OpenGL4MatlabDemos/Contents.m`이에요.

[역주] 원문의 "fancy things(TM)"와 "pretty beta" 표기는 원문 표기로 보여요. 개별 데모 중 VRHMDDemo1·ShepardZoomDemo는 이번 실행에서 따로 번역했고, 나머지 개별 데모의 단독 페이지 존재는 미확인이에요.
