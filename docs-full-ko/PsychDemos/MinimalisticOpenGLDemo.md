# MinimalisticOpenGLDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/MinimalisticOpenGLDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [MinimalisticOpenGLDemo — 최소 구성 OpenGL 3D 렌더링 데모](../../docs/PsychDemos/MinimalisticOpenGLDemo.md)

---

##### > Psychtoolbox > PsychDemos > OpenGL4MatlabDemos

```matlab
MinimalisticOpenGLDemo([multiSample][, imagingPipeline][, checkerBoardTexture][, doAccumulate=0][, hdr=0])
```

이 데모는 Psychtoolbox에서 매우 단순한 3D 렌더링을 수행하기 위해 MATLAB 스크립트 안에서 OpenGL 명령을 사용하는 방법을 보여 줍니다.

기본 조명과 정확히 하나의 광원으로 비춘 정적인 구(ball) 하나를 표시합니다. 이는 원근 투영(perspective projection)으로 화면에 보이는 대상을 그리는 데 필요한 최소한의 코드를 보여 주기 위한 것입니다. 또한 정적인 주전자(teapot)와 원뿔 지붕이 얹힌 작은 상자도 함께 그립니다.

그런 다음 키보드 입력을 기다립니다.

이후에는 기본적인 텍스처 매핑(texture mapping)과 애니메이션 방법을 시연합니다. MATLAB의 `imread()` 함수로 파일 시스템에서 지구 표면 JPEG 이미지를 불러온 뒤, `Screen('MakeTexture')`로 Psychtoolbox 텍스처로 변환하고, `Screen('GetOpenGLTexture')`를 통해 표준 OpenGL 호환 텍스처로 제공합니다. 이 표준 텍스처를 표준 OpenGL 명령으로 구(sphere)에 입힌 다음 간단한 애니메이션 루프에서 회전하는 물체로 그립니다. → 회전하는 지구가 보입니다.

아무 키나 누르면 데모가 멈추고 종료됩니다.

- `multiSample` (선택): 지원하는 하드웨어에서 픽셀당 `'multiSample'`개의 샘플을 사용하는 안티앨리어싱(anti-aliased) 그리기를 활성화할 수 있습니다.
- `imagingPipeline` (선택): 0이 아닌 값으로 설정하면 PTB 영상 처리 파이프라인(image processing pipeline)을 함께 활성화해 테스트할 수 있습니다.
- `checkerBoardTexture` (선택): 0이 아닌 값으로 설정하면 회전하는 구에 "지구 표면 텍스처 이미지" 대신 체커보드(checkerboard) 텍스처를 입힙니다. 이는 알고리즘적 텍스처 생성과, 고주파 경계선 등의 화질을 높이기 위한 삼선형 밉맵 필터링(trilinear mipmap filtering) 사용법을 시연합니다.
- `doAccumulate` (선택): 누적 버퍼(accumulation buffer)를 사용한 추가 모션 블러(motion blur) 효과를 시연할 수 있습니다. `imagingPipeline` 플래그를 `0`으로 두고 `doAccumulate`를 `1`로 설정하면 현재는 구식(deprecated)이며 매우 느린 누적 버퍼 사용법이 시연됩니다. `imagingPipeline`을 `1`로 두고 `doAccumulate`를 `2`로 설정하면 새롭고 빠른 기법이 시연됩니다. 두 방식은 매우 비슷한 코드로 동일한 시각 효과를 내지만, 후자는 최신 하드웨어에서 잘 지원되며 훨씬 더 유연하고 훨씬 빠릅니다.
- `hdr` (선택): `1`로 설정하면 시스템 환경이 허용하는 경우 HDR("High Dynamic Range") 디스플레이 장치에 표시되도록 창을 설정합니다. 시스템 요구 사항과 설정 안내는 `help PsychHDR`를 참고하십시오.

### OpenGL 사용과 관련한 주요 구현 세부 사항 (Notable implementation details regarding use of OpenGL)

스크립트 상단의 `InitializeMatlabOpenGL` 호출은 MATLAB-OpenGL 툴박스를 초기화하고, OpenGL 툴박스와 Psychtoolbox가 올바르게 연동될 수 있도록 Psychtoolbox의 3D 그래픽 지원을 활성화합니다. 이 호출 이후에는 모든 OpenGL 함수가 C 프로그래밍 언어와 동일하거나 매우 유사한 호출 문법으로 MATLAB에서 제공됩니다. OpenGL 상수는 MATLAB에 최적화된 형식으로 제공되며, 첫 번째 밑줄(`_`)이 점(`.`)으로 바뀝니다(예: C 스타일 `GL_DEPTH_TEST` 대신 `GL.DEPTH_TEST`).

Psychtoolbox 화면 창(Onscreen window) 또는 오프스크린 창(offscreen window)에 OpenGL 3D 그리기 명령으로 3D 자극을 그리려면 먼저 `Screen('BeginOpenGL', windowPtr)`를 호출해야 합니다. OpenGL 그리기를 마치고 표준 `Screen()` 명령을 실행하기 전에는 `Screen('EndOpenGL', windowPtr)`를 호출하여 Psychtoolbox에 3D 그리기가 끝났음을 알려야 합니다.

복잡한 매개변수를 MATLAB으로 반환하는 일부 OpenGL 함수는 아직 구현되지 않았으며 현재 개발 중입니다. 또한 C++나 C 같은 컴파일 언어로 작성할 때보다 성능이 낮습니다 — 이는 MATLAB을 사용할 때 치러야 하는 비용(Matlab tax)입니다 ;-)

툴박스는 각 OpenGL 명령이 실행될 때마다 오류가 발생했는지 확인하며, 오류가 있으면 오류 메시지와 함께 스크립트를 중단합니다. 코드가 안정화되어 속도를 조금이라도 더 끌어올리기 위해 이 오류 검사를 끄고 싶다면 스크립트 상단에서 `InitializeMatlabOpenGL` 대신 `InitializeMatlabOpenGL(0,0)`을 호출하면 됩니다. 그러면 자동 오류 검사가 비활성화되며, 필요할 때 `gluErrorString`이나 `glGetError` 명령으로 코드에서 수동 오류 검사를 수행할 수 있습니다.

그 외에는 MATLAB용 OpenGL 사용법이 C 언어용 OpenGL과 동일합니다. C에서 OpenGL 코딩에 익숙하다면 MATLAB+PTB로 넘어가는 데 거의 노력이 들지 않습니다. OpenGL을 처음 접한다면 좋은 서적을 구하거나 인터넷의 수많은 OpenGL 튜토리얼을 참고하십시오.

OpenGL Red Book은 OpenGL 프로그래밍의 훌륭한 입문서이자 참고서입니다. Release 1.0은 온라인에서 볼 수 있으며 이후 판본은 서점에서 구입할 수 있습니다:
[https://www.glprogramming.com/red/](https://www.glprogramming.com/red/)

### 추가 정보, 코드 샘플, 튜토리얼, 온라인 문서 (For more infos, code samples, tutorials, online documentation, go to)

[https://www.opengl.org](https://www.opengl.org)

지구 표면 JPEG 이미지는 Linux/KDE 애플리케이션인 `kdeworldclock`에서 가져왔습니다. `kdeworldclock`과 그 구성 요소는 GPL 라이선스로 배포됩니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/OpenGL4MatlabDemos/MinimalisticOpenGLDemo.m`
