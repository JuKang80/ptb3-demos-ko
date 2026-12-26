# SpinningCubeDemo — MATLAB-OpenGL 툴박스 사용 데모

- 원문: https://psychtoolbox.org/docs/SpinningCubeDemo
- 확인 날짜: 2026-12-26
- 번역 범위: 전문

Matlab 스크립트에서 OpenGL 명령으로 Psychtoolbox에서 funky한 3D 애니메이션을 하는 방법을 보여 줘요. 호출 구문과 인자는 원문에 없어 미확인이에요. 무작위로 회전하는 텍스처 입힌 큐브를 보여 주는데, 큐브 여섯 면은 파일에서 불러온 이진 텍스처 데이터로 텍스처가 입혀져요. 아무 키나 누르면 데모가 멈춰요.

주목할 구현 세부 사항은 이래요. 스크립트 맨 위의 `InitializeMatlabOpenGL(1)` 호출이 Matlab-OpenGL 툴박스를 초기화하고 Psychtoolbox의 3D gfx 지원을 켜서 OpenGL 툴박스와 Psychtoolbox가 제대로 맞물리게 해요. 이 호출 뒤에는 모든 OpenGL 함수를 C 프로그래밍 언어와 같거나 매우 비슷한 호출 문법으로 Matlab에서 쓸 수 있어요. OpenGL 상수는 C식, 예를 들어 `GL_DEPTH_TEST`로도, Matlab에 최적화된 형식으로도 제공되는데 후자는 첫 번째 밑줄이 점으로 바뀌어 예를 들어 `GL.DEPTH_TEST`예요. 전자는 C로 쓴 OpenGL 코드를 Matlab M-파일에 복사해 붙여 넣고 싶을 때 더 편하지만, 모든 코드를 하나의 M-파일이나 함수에 넣을 때만 동작해요. 후자는 하위 함수에서도 동작하는데, 각 함수 맨 위에 "global GL"과 "global GLU" 명령을 넣으면 돼요. 원문은 이 불편함이 Matlab 설계 때문에 피할 수 없다고 해요.

Psychtoolbox 온스크린 창이나 오프스크린 창에 3D 자극을 그리는 OpenGL 3D 그리기 명령을 실행하려면 `Screen('BeginOpenGL', windowPtr)`를 호출해야 해요. OpenGL 그리기가 끝나고 표준 `Screen()` 명령을 실행하기 전에는 `Screen('EndOpenGL', windowPtr)`를 호출해 3D 그리기가 끝났음을 Psychtoolbox에 알려야 해요.

복잡한 인자를 Matlab으로 반환하는 일부 OpenGL 함수는 아직 구현되지 않았고 작업 중이에요. 성능도 C++나 C 같은 컴파일 언어보다 낮을 텐데, 원문은 이를 Matlab 세금이라고 표현해요. 그 밖에는 Matlab용 OpenGL 사용이 C 프로그래밍 언어용 OpenGL과 같아요. C로 OpenGL 코딩에 익숙하면 Matlab+PTB로 옮기는 데 노력이 들지 않고, OpenGL을 모르면 좋은 책을 구하거나 인터넷의 많은 OpenGL 튜토리얼 중 하나를 방문하라고 권해요. OpenGL Red Book을 입문·참고서로 소개하고 1.0판 온라인 주소와 opengl.org를 안내해요.

Matlab용 OpenGL 툴박스는 캐나다 University of York의 Prof. Richard F. Murray가 GPL 라이선스로 개발해 기여했어요.

파일 위치는 `Psychtoolbox/PsychDemos/OpenGL4MatlabDemos/SpinningCubeDemo.m`이에요.

[역주] 원문의 "funky", "stims", "C-Style" 표기는 원문 표기로 보여요.
