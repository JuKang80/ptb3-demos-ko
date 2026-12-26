# HDRMinimalisticOpenGLDemo — HDR 디스플레이용 MATLAB-OpenGL 데모

- 원문: https://psychtoolbox.org/docs/HDRMinimalisticOpenGLDemo
- 확인 날짜: 2026-12-26
- 번역 범위: 전문

HDR(High Dynamic Range) 디스플레이에서 MATLAB-OpenGL 툴박스를 쓰는 방법을 보여 주는 데모예요. 호출 구문과 인자는 원문에 없어 미확인이에요. 일반 MinimalisticOpenGLDemo와 다른 점은 HDR 지원을 요청하는 PsychImaging 호출과, HDR 디스플레이의 큰 동적 범위를 더 잘 활용하도록 광원 세기를 설정한 것뿐이에요.

Matlab 스크립트에서 OpenGL 명령으로 Psychtoolbox에서 아주 지루한 3D 렌더링을 하는 방법을 보여 줘요. 기본 조명과 정확히 하나의 광원으로 비춘 정적인 공 하나를 보여 주는데, 원근 투영으로 보이는 무언가를 그리는 최소 코드량을 보여 주려는 거예요. 정적인 주전자와 원뿔 지붕이 있는 작은 상자도 그려요. 그다음 키보드 입력을 기다려요.

이후에는 기본 텍스처 매핑과 애니메이션을 보여 줘요. Matlab의 imread() 함수로 파일시스템에서 지구 표면 JPEG 이미지를 불러오고, `Screen('MakeTexture')`로 Psychtoolbox 텍스처로 바꾼 뒤, `Screen('GetOpenGLTexture')`로 표준 OpenGL 호환 텍스처로 제공해요. 이 표준 텍스처를 표준 OpenGL 명령으로 구에 입히고, 마지막으로 구를 단순한 애니메이션 루프에서 회전하는 객체로 그려요. 회전하는 지구를 보게 돼요. 아무 키나 누르면 데모가 멈추고 끝나요.

스크립트 맨 위의 `InitializeMatlabOpenGL` 호출이 Matlab-OpenGL 툴박스를 초기화하고 Psychtoolbox의 3D gfx 지원을 켜요. 이 호출 뒤에는 모든 OpenGL 함수를 C 프로그래밍 언어와 같거나 매우 비슷한 호출 문법으로 Matlab에서 쓸 수 있어요. OpenGL 상수는 Matlab에 최적화된 형식으로 제공되는데, 첫 번째 밑줄이 점으로 바뀌어 예를 들어 C식 `GL_DEPTH_TEST` 대신 `GL.DEPTH_TEST`예요.

Psychtoolbox 온스크린 창이나 오프스크린 창에 3D 자극을 그리려면 `Screen('BeginOpenGL', windowPtr)`를 호출하고, OpenGL 그리기가 끝나고 표준 `Screen()` 명령을 실행하기 전에는 `Screen('EndOpenGL', windowPtr)`를 호출해야 해요.

복잡한 인자를 Matlab으로 반환하는 일부 OpenGL 함수는 아직 구현되지 않았고 작업 중이에요. 성능도 C++나 C 같은 컴파일 언어보다 낮을 텐데, 원문은 이를 Matlab 세금이라고 표현해요. 툴박스는 각 OpenGL 명령 실행 뒤 오류가 발생했는지 검사하고, 오류가 있으면 스크립트를 오류 메시지와 함께 중단해요. 코드에 만족해 속도를 조금 더 짜내기 위해 이 오류 검사를 끄고 싶으면 스크립트 맨 위에서 `InitializeMatlabOpenGL` 대신 `InitializeMatlabOpenGL(0,0)`을 호출하면 돼요. 그러면 자동 오류 검사가 꺼지고, 원하면 gluErrorString이나 glGetError 명령으로 직접 오류 검사를 할 수 있어요.

그 밖에는 Matlab용 OpenGL 사용이 C 프로그래밍 언어용 OpenGL과 같아요. OpenGL Red Book을 입문·참고서로 소개하고 1.0판 온라인 주소와 opengl.org를 안내해요. 지구 표면 JPEG 이미지는 Linux/KDE 애플리케이션 kdeworldclock에서 가져왔고, kdeworldclock과 그 구성 요소는 GPL 라이선스예요.

파일 위치는 `Psychtoolbox/PsychDemos/HDRMinimalisticOpenGLDemo.m`이에요.

[역주] 원문의 earths, Matlabs, stims, infos 표기는 원문 표기로 보여요.
