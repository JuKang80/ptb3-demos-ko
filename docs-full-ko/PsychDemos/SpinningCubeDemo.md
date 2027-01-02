# SpinningCubeDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/SpinningCubeDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [SpinningCubeDemo — MATLAB-OpenGL 3D 회전 큐브 데모](../../docs/PsychDemos/SpinningCubeDemo.md)

---

##### > Psychtoolbox > PsychDemos > OpenGL4MatlabDemos

`SpinningCubeDemo` — MATLAB-OpenGL 툴박스 사용 시연

이 데모는 MATLAB 스크립트에서 OpenGL 명령을 사용해 Psychtoolbox에서 역동적인 3D 애니메이션을 수행하는 방법을 시연합니다.

무작위로 회전하며 텍스처가 입혀진 정육면체(cube)를 표시합니다. 정육면체의 여섯 면은 파일에서 불러온 이진 텍스처 데이터로 텍스처 매핑됩니다.

아무 키나 누르면 데모를 중지합니다.

주목할 만한 구현 세부 사항:

스크립트 상단의 `InitializeMatlabOpenGL(1)` 호출은 MATLAB-OpenGL 툴박스를 초기화하고, OpenGL 툴박스와 Psychtoolbox 간의 올바른 연동을 위해 Psychtoolbox의 3D 그래픽 지원을 활성화합니다.

이 호출 이후에는 모든 OpenGL 함수가 C 프로그래밍 언어와 동일하거나 매우 유사한 호출 문법으로 MATLAB에서 사용 가능해집니다. OpenGL 상수는 C 스타일(예: `GL_DEPTH_TEST`)과 MATLAB에 최적화된 형식(첫 번째 밑줄을 점으로 바꾼 형식, 예: `GL.DEPTH_TEST`) 두 가지로 제공됩니다. 앞의 스타일은 C로 작성된 OpenGL 코드를 MATLAB M-파일에 복사해 붙여 넣어 사용할 때 더 편리하지만, 모든 코드를 단일 M-파일이나 함수 안에 넣을 때만 작동합니다. 뒤의 스타일은 각 함수 상단에 `"global GL"`과 `"global GLU"` 명령을 넣으면 하위 함수에서도 작동합니다. 이러한 불편함은 MATLAB의 설계 특성상 피할 수 없습니다.

Psychtoolbox의 온스크린(onscreen) 또는 오프스크린(offscreen) 윈도우에 3D 자극을 그리기 위해 OpenGL 3D 그리기 명령을 실행하려면 먼저 `Screen('BeginOpenGL', windowPtr)`을 호출해야 합니다. OpenGL 그리기를 마치고 표준 `Screen()` 명령을 실행하기 전에는 `Screen('EndOpenGL', windowPtr)`을 호출해 3D 그리기가 끝났음을 Psychtoolbox에 알려야 합니다.

복잡한 매개변수를 MATLAB으로 반환하는 일부 OpenGL 함수는 아직 구현되지 않았으며 현재 작업 중입니다. 또한 C++나 C 같은 컴파일 언어로 코딩할 때보다 성능이 낮습니다 — 이는 감수해야 하는 MATLAB 세금(Matlab tax)입니다 ;-)

그 외에 OpenGL for Matlab의 사용법은 C 프로그래밍 언어의 OpenGL과 동일합니다. C에서 OpenGL 코딩에 익숙하다면 MATLAB+PTB로 전환하는 데 거의 노력이 들지 않습니다. OpenGL을 모른다면 좋은 서적을 보거나 인터넷의 수많은 OpenGL 튜토리얼 중 하나를 참고하십시오.

OpenGL Red Book은 OpenGL 프로그래밍을 위한 훌륭한 입문서이자 레퍼런스입니다. Release 1.0은 온라인에서 볼 수 있으며, 이후 판본은 일반 서점에서 구매할 수 있습니다:

https://www.opengl.org/documentation/red_book_1.0/

### 추가 정보, 코드 샘플, 튜토리얼, 온라인 문서:

https://www.opengl.org

OpenGL for Matlab 툴박스는 캐나다 York 대학교의 Richard F. Murray 교수가 개발하여 GPL 라이선스로 기여했습니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/OpenGL4MatlabDemos/SpinningCubeDemo.m`
