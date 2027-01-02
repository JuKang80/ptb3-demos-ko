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

이 데모는 MATLAB 스크립트에서 OpenGL 명령을 사용해 Psychtoolbox에서 아주 단순한 3D 렌더링을 수행하는 방법을 시연합니다.

기본 조명과 정확히 하나의 광원으로 비춰진 정적 구체(static ball) 하나를 표시합니다. 이는 원근 투영(perspective projection)으로 눈에 보이는 무언가를 그리기 위한 최소한의 코드를 보여 주기 위한 것입니다. 또한 정적 주전자(teapot)와 원뿔 지붕이 올라간 작은 상자도 함께 그립니다.

그런 다음 키보드 입력을 기다립니다.

그 이후에는 기본적인 텍스처 매핑(texture mapping)과 애니메이션 수행 방법을 시연합니다. MATLAB의 `imread()` 함수를 사용해 파일시스템에서 지구 표면의 JPEG 이미지를 불러온 뒤, `Screen('MakeTexture')`로 이미지를 Psychtoolbox 텍스처로 변환하고, `Screen('GetOpenGLTexture')`를 통해 이 텍스처를 표준 OpenGL 호환 텍스처로 제공합니다. 이 표준 텍스처는 표준 OpenGL 명령을 사용해 구체에 적용되며, 마지막으로 단순한 애니메이션 루프에서 회전하는 객체로 구체가 그려집니다. 즉, 회전하는 지구를 보게 됩니다.

아무 키나 누르면 데모가 중지되고 종료됩니다.

- `multiSample`: 선택 매개변수로, 이를 지원하는 하드웨어에서 픽셀당 `multiSample`개 샘플을 사용하는 안티앨리어싱 그리기(anti-aliased drawing)를 활성화합니다.
- `imagingPipeline`: 선택 매개변수로, 0이 아닌 값으로 설정하면 PTB 이미지 처리 파이프라인(image processing pipeline)도 함께 테스트할 수 있도록 이를 활성화합니다.
- `checkerBoardTexture`: 선택 매개변수로, 0이 아닌 값으로 설정하면 회전하는 구체에 "지구 표면 텍스처 이미지" 대신 체커보드 텍스처(checkerboard texture)를 적용합니다. 이는 알고리즘 기반 텍스처 생성과 고주파 경계선 등의 화질을 개선하기 위한 삼선형 밉맵 필터링(trilinear mipmap filtering) 사용법을 시연합니다.
- `doAccumulate`: 선택 매개변수로, 누적 버퍼(accumulation buffer)를 사용한 추가 모션 블러(motion blur) 효과를 시연합니다. `imagingPipeline` 플래그를 `0`으로 설정하고 `doAccumulate`를 `1`로 설정하면, 오늘날에는 폐기되었고 매우 느린 누적 버퍼의 사용법을 시연합니다. `imagingPipeline`을 `1`로 설정하고 `doAccumulate`를 `2`로 설정하면 새롭고 빠른 기법을 시연합니다. 두 방식 모두 매우 비슷한 코드로 동일한 시각적 효과를 내지만, 후자는 최신 하드웨어에서 잘 지원되며 훨씬 더 유연하고 훨씬 더 빠릅니다.
- `hdr`: 선택 매개변수로, `1`로 설정하면 시스템 환경이 허용할 경우 HDR("High Dynamic Range") 디스플레이 장치에 표시되도록 윈도우를 설정합니다. 시스템 요구 사항과 설정 안내는 `help PsychHDR`를 참조하십시오.

### OpenGL 사용과 관련된 주요 구현 세부 사항 (Notable implementation details regarding use of OpenGL)

스크립트 상단의 `InitializeMatlabOpenGL` 호출은 MATLAB-OpenGL 툴박스를 초기화하고, OpenGL 툴박스와 Psychtoolbox가 올바르게 연동될 수 있도록 Psychtoolbox의 3D 그래픽 지원을 활성화합니다. 이 호출 이후에는 모든 OpenGL 함수를 C 프로그래밍 언어와 동일하거나 매우 유사한 호출 문법으로 MATLAB에서 사용할 수 있습니다. OpenGL 상수는 MATLAB에 최적화된 형식으로 제공되며, 첫 번째 밑줄(`_`)이 점(`.`)으로 대체됩니다(예: C 스타일의 `GL_DEPTH_TEST` 대신 `GL.DEPTH_TEST`).

Psychtoolbox 온스크린 또는 오프스크린 윈도우에 3D 자극을 그리기 위해 OpenGL 3D 그리기 명령을 실행하려면 먼저 `Screen('BeginOpenGL', windowPtr)`를 호출해야 합니다. OpenGL 그리기를 마치고 표준 `Screen()` 명령을 실행하기 전에는 `Screen('EndOpenGL', windowPtr)`를 호출하여 Psychtoolbox에 3D 그리기가 끝났음을 알려야 합니다.

MATLAB으로 복잡한 매개변수를 반환하는 일부 OpenGL 함수는 아직 구현되지 않았으며 현재 진행 중인 작업입니다. 또한 성능은 C++이나 C 같은 컴파일 언어로 코딩할 때보다 낮을 수 있으며, 이는 MATLAB을 사용할 때 감수해야 하는 비용입니다 ;-)

툴박스는 개별 OpenGL 명령을 실행한 뒤 오류가 발생했는지 매번 검사하며, 오류가 있으면 오류 메시지와 함께 스크립트를 중단합니다. 코드가 안정되어 속도를 조금 더 끌어올리기 위해 이러한 오류 검사를 끄고 싶다면, 스크립트 상단에서 `InitializeMatlabOpenGL` 대신 `InitializeMatlabOpenGL(0,0)`을 호출하면 됩니다. 이렇게 하면 자동 오류 검사가 비활성화되며, 원할 경우 `gluErrorString`이나 `glGetError` 명령을 사용해 코드에서 수동으로 오류 검사를 수행할 수 있습니다.

그 외에는 MATLAB용 OpenGL 사용법이 C 프로그래밍 언어용 OpenGL과 동일합니다. C에서 OpenGL 코딩에 익숙하다면 MATLAB+PTB로 전환하는 데 거의 노력이 들지 않습니다. OpenGL을 모른다면 좋은 서적 한 권을 구하거나 인터넷의 수많은 OpenGL 튜토리얼을 참고하십시오.

OpenGL Red Book은 OpenGL 프로그래밍을 위한 훌륭한 입문서이자 참고서입니다. Release 1.0은 온라인에서 볼 수 있으며, 이후 판본은 일반 서점에서 구입할 수 있습니다.

- [http://www.glprogramming.com/red/](http://www.glprogramming.com/red/)

### 더 많은 정보, 코드 샘플, 튜토리얼, 온라인 문서 (For more infos, code samples, tutorials, online documentation, go to)

- [http://www.opengl.org](http://www.opengl.org)

지구 표면 JPEG 이미지는 Linux/KDE 애플리케이션 `kdeworldclock`에서 가져왔습니다. `kdeworldclock`과 그 구성 요소는 GPL 라이선스로 배포됩니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/OpenGL4MatlabDemos/MinimalisticOpenGLDemo.m`
