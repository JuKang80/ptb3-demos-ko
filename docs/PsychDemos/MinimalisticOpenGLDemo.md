# MinimalisticOpenGLDemo — 최소 구성 OpenGL 3D 렌더링 데모

- 원문: https://psychtoolbox.org/docs/MinimalisticOpenGLDemo
- 확인 날짜: 2026-12-26
- 번역 범위: 전문

사용법: `MinimalisticOpenGLDemo([multiSample][, imagingPipeline][, checkerBoardTexture][, doAccumulate=0][, hdr=0])`

Matlab 스크립트에서 OpenGL 명령으로 Psychtoolbox에서 매우 지루한 3D 렌더링을 하는 방법을 보여 줘요. 기본 조명과 정확히 하나의 광원으로 비춘 정지한 공 하나를 보여 주는데, 원근 투영으로 보이는 무언가를 그리는 최소 코드량을 보여 주려는 거예요. 정지한 주전자와 원뿔 지붕이 있는 작은 상자도 그려요. 그다음 키보드 입력을 기다려요.

그 뒤에는 기본 텍스처 매핑과 애니메이션을 보여 줘요. 파일시스템에서 지구 표면 JPEG 이미지를 Matlab `imread()`로 읽고, `Screen('MakeTexture')`로 Psychtoolbox 텍스처로 바꾼 뒤, `Screen('GetOpenGLTexture')`로 표준 OpenGL 호환 텍스처로 제공해요. 이 텍스처를 표준 OpenGL 명령으로 구에 입히고, 단순 애니메이션 루프에서 회전하는 물체로 그려 회전하는 지구를 보여 줘요. 아무 키나 누르면 데모가 끝나요.

선택 인자 `multiSample`은 이를 지원하는 하드웨어에서 픽셀당 `multiSample`개 샘플로 안티에일리어싱 그리기를 켜요. `imagingPipeline`을 0이 아닌 값으로 설정하면 PTB 이미지 처리 파이프라인을 켜서 그것도 테스트해요. `checkerBoardTexture`를 0이 아닌 값으로 설정하면 지구 표면 텍스처 이미지 대신 체커보드 텍스처를 회전 구에 입혀, 알고리즘 텍스처 생성과 고주파 경계 등에서 화질을 높이는 삼선형 밉맵 필터링 사용을 보여 줘요. `doAccumulate`는 누적 버퍼를 이용한 추가 모션 블러 효과를 보여 줘요. `imagingPipeline` 플래그를 0으로, `doAccumulate`를 1로 설정하면 요즘은 구식이고 극도로 느린 누적 버퍼 사용을 보여 주고, `imagingPipeline`을 1로, `doAccumulate`를 2로 설정하면 새롭고 빠른 기법을 보여 줘요. 둘 다 매우 비슷한 코드로 같은 시각 효과를 내지만, 후자가 최신 하드웨어에서 잘 지원되고 훨씬 유연하며 훨씬 빠르다고 해요. `hdr`를 1로 설정하면 시스템 설정이 허용할 때 HDR("High Dynamic Range") 디스플레이 장치 표시용으로 창을 설정해요. 시스템 요구 사항과 설정 안내는 "help PsychHDR"를 보라고 해요.

OpenGL 사용의 주목할 구현 세부 사항은 이래요. 스크립트 맨 위의 `InitializeMatlabOpenGL` 호출이 Matlab-OpenGL 툴박스를 초기화하고 Psychtoolbox의 3D gfx 지원을 켜서 OpenGL 툴박스와 Psychtoolbox가 제대로 맞물리게 해요. 이 호출 뒤에는 모든 OpenGL 함수를 C 프로그래밍 언어와 같거나 매우 비슷한 호출 문법으로 Matlab에서 쓸 수 있어요. OpenGL 상수는 Matlab에 최적화된 형식으로 제공되는데, 첫 번째 밑줄이 점으로 바뀌어요. 예를 들어 C식 `GL_DEPTH_TEST` 대신 `GL.DEPTH_TEST`예요.

Psychtoolbox 온스크린 창이나 오프스크린 창에 3D 자극을 그리는 OpenGL 3D 그리기 명령을 실행하려면 `Screen('BeginOpenGL', windowPtr)`를 호출해야 해요. OpenGL 그리기가 끝나고 표준 `Screen()` 명령을 실행하기 전에는 `Screen('EndOpenGL', windowPtr)`를 호출해 3D 그리기가 끝났음을 Psychtoolbox에 알려야 해요.

복잡한 인자를 Matlab으로 반환하는 일부 OpenGL 함수는 아직 구현되지 않았고 작업 중이에요. 성능도 C++나 C 같은 컴파일 언어보다 낮을 텐데, 원문은 이를 Matlab 세금이라고 표현해요. 툴박스는 각 OpenGL 명령 실행 뒤 오류를 일으켰는지 확인하고, 그랬으면 오류 메시지와 함께 스크립트를 중단해요. 코드에 만족하고 속도를 조금 더 짜내려고 이 오류 확인을 끄고 싶으면 스크립트 맨 위에서 `InitializeMatlabOpenGL` 대신 `InitializeMatlabOpenGL(0,0)`을 호출하면 돼요. 그러면 자동 오류 확인이 꺼지고, 원하면 `gluErrorString`이나 `glGetError` 명령으로 수동 오류 확인을 할 수 있어요.

그 밖에는 Matlab용 OpenGL 사용이 C 프로그래밍 언어용 OpenGL과 같아요. C로 OpenGL 코딩에 익숙하면 Matlab+PTB로 옮기는 데 노력이 들지 않고, OpenGL을 모르면 좋은 책을 구하거나 인터넷의 많은 OpenGL 튜토리얼 중 하나를 방문하라고 권해요. OpenGL Red Book을 입문·참고서로 소개하고 온라인 주소와 opengl.org를 안내해요. 지구 표면 JPEG 이미지는 Linux/KDE 애플리케이션 kdeworldclock에서 가져왔고 GPL 라이선스예요.

파일 위치는 `Psychtoolbox/PsychDemos/OpenGL4MatlabDemos/MinimalisticOpenGLDemo.m`이에요.

[역주] 원문의 "earths surface", "Matlabs imread()", "a \"earth surface texture image\"", "stims" 표기는 원문 표기로 보여요. `multiSample`·`imagingPipeline`·`checkerBoardTexture`의 기본값은 호출 구문에 없어 미확인이에요.
