% OpenGL4MatlabDemos
%
% 이 폴더에는 Matlab에서 OpenGL을 직접 사용해 3D 자극을 만들거나
% 다른 멋진 것(TM)들을 해 보는 M파일들이 들어 있습니다.
%
% 이 데모들은 모두 꽤 베타 버전이고 다소 거칠다 보니, 행운을 빕니다!
%
% CylinderAnnulusOpenGLDemo -- Matlab 스크립트에서 OpenGL 명령을 사용해 2D 이미지를
%                              3D 원통 투영 표면에 매핑합니다.
%
% DrawDots3DDemo            -- 3D 점 그리기용 moglDrawDots3D 명령과
%                              3D 점 애니메이션용 고속 GLSL 버텍스 셰이딩의
%                              사용법을 보여 줍니다.
%
% FDFDemo                   -- moglFDF()로 렌더링한 운동 자극의
%                              "formless dot field" 구조를 보여 주는 데모입니다.
%
% GLSLDemo                  -- GLSL OpenGL 셰이딩 언어의 사용법을 보여 줍니다.
%
% MinimalisticOpenGLDemo    -- 좋은 입문 데모입니다. 먼저 간단한 조명이 있는
%                              간단한 장면을 그리고, 그다음 Texture 매핑의
%                              기본 사용법을 보여 주는 회전하는 지구본의 간단한
%                              애니메이션을 그립니다.
%
% MorphDemo              -- 미리 만든 3D 객체를 파일 시스템에서 불러오고
%                           Psychtoolbox 함수 moglmorpher()로 서로 모핑하는
%                           방법을 보여 줍니다. Psychtoolbox는 표준 3D
%                           소프트웨어에서 만들 수 있는 간단한 Alias-Wavefront
%                           OBJ 파일을 불러올 수 있습니다.
%
% MorphTextureDemo       -- MorphDemo와 비슷하지만 GPU 가속 Texture 모핑도
%                           포함합니다.
%
% ShepardZoomDemo        -- Shepard tone 착시의 시각적 버전입니다.
%
% SpinningCubeDemo       -- Texture 매핑을 도입해 UtahTeapotDemo를 확장합니다.
%
% SpinningMovieCube      -- Quicktime 동영상 파일을 재생하는 큐브 면을 추가해
%                           SpinningCubeDemo를 확장하며, Psychtoolbox와 Matlab
%                           OpenGL 사이의 Texture 교환을 보여 줍니다.
%
% SuperShapeDemo         -- 소위 SuperShape를 OpenGL로 렌더링합니다.
%
% UtahTeapotDemo         -- 회전하는 3D 주전자를 그리며, 조명, 카메라, 기하의
%                           기본 설정을 보여 줍니다.
%
% VRHMDDemo1             -- 진정한 몰입을 위해 VR HMD 헤드셋에 3D 렌더링 장면을 표시합니다.
