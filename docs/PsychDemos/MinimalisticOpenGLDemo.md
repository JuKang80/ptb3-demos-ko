# MinimalisticOpenGLDemo — 최소 구성 OpenGL 3D 렌더링 데모

> 📘 원문 번역본: [MinimalisticOpenGLDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/MinimalisticOpenGLDemo.md)

MATLAB 스크립트에서 OpenGL 명령으로 기본 3D 도형(공·주전자·원뿔 지붕 상자)과 텍스처가 입혀진 회전 지구 애니메이션을 렌더링하는 최소 구성 데모입니다. `imread`와 `Screen('MakeTexture')`, `Screen('GetOpenGLTexture')`를 조합해 Psychtoolbox 텍스처를 표준 OpenGL 3D 객체에 입히는 흐름을 보여 줍니다.

## 자주 쓰는 예시

```matlab
MinimalisticOpenGLDemo;                  % 기본 설정으로 3D 도형 및 회전 지구 데모 실행
MinimalisticOpenGLDemo(4, 1, 1, 2, 0);   % 4x 안티에일리어싱·체커보드·고속 모션 블러 적용
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `multiSample` | 지원하는 하드웨어에서 픽셀당 멀티샘플 수로 안티에일리어싱 그리기 활성화 | 원문 미기재 |
| `imagingPipeline` | `0`이 아니면 Psychtoolbox 이미징 파이프라인을 활성화해 함께 테스트 | 원문 미기재 |
| `checkerBoardTexture` | `0`이 아니면 지구 이미지 대신 절차적 체커보드 텍스처와 삼선형 밉맵 필터링 적용 | 원문 미기재 |
| `doAccumulate` | 모션 블러 데모 모드(`imagingPipeline=0, doAccumulate=1` 구식 누적 버퍼, `imagingPipeline=1, doAccumulate=2` 최신 고속 기법) | `0` |
| `hdr` | `1`이면 시스템이 지원할 때 HDR 디스플레이 출력용 창 설정(`help PsychHDR` 참고) | `0` |

## 주의할 점

- 스크립트 상단에서 `InitializeMatlabOpenGL`을 호출해야 3D 지원이 켜지며, OpenGL 상수는 첫 밑줄 대신 점 표기(`GL.DEPTH_TEST`)를 사용합니다. 3D 그리기는 반드시 `Screen('BeginOpenGL', windowPtr)`와 `Screen('EndOpenGL', windowPtr)` 사이에서 수행해야 표준 `Screen()` 명령과 충돌하지 않습니다.
- 구식 누적 버퍼(`imagingPipeline=0, doAccumulate=1`)는 극도로 느리므로 모션 블러에는 `imagingPipeline=1, doAccumulate=2`를 사용합니다. 기본 자동 오류 검사가 매 OpenGL 호출마다 실행되어 성능이 떨어질 수 있으며, 코드 검증 후 속도가 필요하면 `InitializeMatlabOpenGL(0, 0)`으로 끄고 `glGetError`/`gluErrorString`으로 수동 검사합니다.
- 복잡한 반환 인자를 쓰는 일부 OpenGL 함수는 미구현일 수 있으며, 정적 장면 후 키 입력 시 회전 지구 애니메이션으로 전환되고 다시 아무 키나 누르면 종료합니다. 파일 위치는 `Psychtoolbox/PsychDemos/OpenGL4MatlabDemos/MinimalisticOpenGLDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/MinimalisticOpenGLDemo](https://psychtoolbox.org/docs/MinimalisticOpenGLDemo) · 확인: 2026-12-26 · 관련: [HDRMinimalisticOpenGLDemo](HDRMinimalisticOpenGLDemo.md), [OpenGL4MatlabDemos](OpenGL4MatlabDemos.md), [BeginOpenGL](../Screen/BeginOpenGL.md), [EndOpenGL](../Screen/EndOpenGL.md), [GetOpenGLTexture](../Screen/GetOpenGLTexture.md), [PsychHDR](../PsychGLImageProcessing/PsychHDR.md)</sub>
