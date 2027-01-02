# HDRMinimalisticOpenGLDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/HDRMinimalisticOpenGLDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [HDRMinimalisticOpenGLDemo — HDR 디스플레이용 3D OpenGL 기본 데모](../../docs/PsychDemos/HDRMinimalisticOpenGLDemo.md)

---

##### > Psychtoolbox > PsychDemos

`HDRMinimalisticOpenGLDemo` — HDR(High Dynamic Range) 디스플레이에서 MATLAB-OpenGL 툴박스를 사용하는 방법을 시연합니다.

일반 `MinimalisticOpenGLDemo`와의 차이점은 HDR 지원을 요청하는 `PsychImaging` 호출과, HDR 디스플레이의 넓은 동적 범위(dynamic range)를 더 잘 활용하기 위한 광원 강도(lightsource intensities) 설정뿐입니다.

이 데모는 MATLAB 스크립트에서 OpenGL 명령을 사용해 Psychtoolbox 안에서 매우 단순한 3D 렌더링을 수행하는 방법을 보여 줍니다. 기본 조명과 단 하나의 광원으로 비춘 정적인 공 하나를 표시하며, 이는 원근 투영(perspective projection)으로 화면에 보이는 무언가를 그리기 위한 최소한의 코드를 시연하기 위한 것입니다. 또한 정적인 주전자(teapot)와 원뿔 지붕이 올라간 작은 상자도 함께 그립니다.

그런 다음 키보드 입력을 기다립니다.

그 이후에는 기본적인 텍스처 매핑(texture mapping)과 애니메이션 구현 방법을 보여 줍니다. MATLAB의 `imread()` 함수로 파일 시스템에서 지구 표면 JPEG 이미지를 불러온 뒤 `Screen('MakeTexture')`로 Psychtoolbox 텍스처로 변환하고, `Screen('GetOpenGLTexture')`로 이 텍스처를 표준 OpenGL 호환 텍스처로 제공합니다. 표준 OpenGL 명령을 사용해 이 텍스처를 구체에 적용하고, 마지막으로 간단한 애니메이션 루프 안에서 회전하는 객체로 그립니다. 그 결과 회전하는 지구를 볼 수 있습니다.

아무 키나 누르면 데모가 종료됩니다.

### OpenGL 사용과 관련한 주요 구현 세부 사항 (Notable implementation details regarding use of OpenGL)

스크립트 상단의 `InitializeMatlabOpenGL` 호출은 MATLAB-OpenGL 툴박스를 초기화하고, OpenGL 툴박스와 Psychtoolbox 간의 올바른 연동을 위해 Psychtoolbox의 3D 그래픽 지원을 활성화합니다.

이 호출 이후에는 C 프로그래밍 언어와 동일하거나 매우 유사한 호출 문법으로 모든 OpenGL 함수를 MATLAB에서 사용할 수 있습니다. OpenGL 상수는 MATLAB에 최적화된 형태로 제공되며, 첫 번째 밑줄(`_`)이 점(`.`)으로 바뀝니다(예: C 스타일의 `GL_DEPTH_TEST` 대신 `GL.DEPTH_TEST`).

Psychtoolbox의 화면 창(Onscreen window) 또는 오프스크린 창(offscreen window)에 3D 자극을 그리기 위해 OpenGL 3D 그리기 명령을 실행하려면 먼저 `Screen('BeginOpenGL', windowPtr)`를 호출해야 합니다. OpenGL 그리기를 마치고 표준 `Screen()` 명령을 다시 실행하기 전에는 `Screen('EndOpenGL', windowPtr)`를 호출해 3D 그리기가 끝났음을 Psychtoolbox에 알려야 합니다.

복잡한 매개변수를 MATLAB으로 반환하는 일부 OpenGL 함수는 아직 구현되지 않았으며 현재 개발 중입니다. 또한 C++이나 C 같은 컴파일 언어로 작성할 때보다 성능이 낮을 수 있는데, 이는 MATLAB 사용에 따르는 비용입니다.

이 툴박스는 개별 OpenGL 명령을 실행할 때마다 오류가 발생했는지 검사하며, 오류가 있으면 오류 메시지와 함께 스크립트를 중단합니다. 코드가 완성되어 자동 오류 검사를 끄고 속도를 조금 더 높이고 싶다면, 스크립트 상단에서 `InitializeMatlabOpenGL` 대신 `InitializeMatlabOpenGL(0,0)`을 호출할 수 있습니다. 이렇게 하면 자동 오류 검사가 비활성화되며, 원할 경우 `gluErrorString`이나 `glGetError` 명령으로 코드 내에서 수동 오류 검사를 수행할 수 있습니다.

그 외에는 MATLAB용 OpenGL 사용법이 C 프로그래밍 언어용 OpenGL과 동일합니다. C에서 OpenGL 코딩에 익숙하다면 MATLAB+PTB로 거의 노력 없이 전환할 수 있습니다. OpenGL을 처음 접한다면 좋은 서적을 구해 읽거나 인터넷의 수많은 OpenGL 튜토리얼을 참고하십시오.

OpenGL Red Book은 OpenGL 프로그래밍의 훌륭한 입문서이자 참고서입니다. 1.0판은 온라인에서 볼 수 있으며, 이후 판본은 서점에서 구입할 수 있습니다.

- [http://www.opengl.org/documentation/red_book_1.0/](http://www.opengl.org/documentation/red_book_1.0/)

### 추가 정보, 코드 샘플, 튜토리얼, 온라인 문서 (For more infos, code samples, tutorials, online documentation, go to)

- [http://www.opengl.org](http://www.opengl.org)

지구 표면 JPEG 이미지는 Linux/KDE 애플리케이션 `kdeworldclock`에서 가져왔습니다. `kdeworldclock`과 그 구성 요소는 GPL 라이선스로 배포됩니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/HDRMinimalisticOpenGLDemo.m`
