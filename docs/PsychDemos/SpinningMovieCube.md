# SpinningMovieCube — 동영상 텍스처 큐브 데모

- 원문: https://psychtoolbox.org/docs/SpinningMovieCube
- 확인 날짜: 2026-12-26
- 번역 범위: 전문

Matlab 스크립트에서 OpenGL 명령과 PTB의 동영상 재생 함수를 함께 쓰는 방법을 보여 주는 데모예요. 호출 구문과 인자는 원문에 없어 미확인이에요. 무작위로 회전하는 3차원 텍스처 큐브를 보여 주는데, 큐브 여섯 면에는 QuickTime 동영상 파일에서 불러와 재생하는 영상이 나와요. 아무 키나 누르면 언제든 데모가 멈춰요.

구현은 SpinningCubeDemo와 거의 같으니 그 파일을 먼저 이해하라고 원문이 안내해요. 이 데모는 `Screen('GetOpenGLTexture')` 함수로 동영상에서 불러온 Psychtoolbox 텍스처를 OpenGL이 3D 텍스처 매핑에 쓸 수 있게 만들어요. 동영상 파일을 열고 루프에서 프레임마다 영상을 가져오며, Psychtoolbox 텍스처로 저장된 영상을 표준 OpenGL 텍스처로 만들어 회전하는 큐브 면에 그려요.

파일 위치는 `Psychtoolbox/PsychDemos/OpenGL4MatlabDemos/SpinningMovieCube.m`이에요.

[역주] 원문 첫 줄은 함수명을 SpinningMovieCubeDemo로 적지만 파일명과 페이지 제목은 SpinningMovieCube예요. quicktime 소문자 표기도 원문 표기예요.
