# HDRMinimalisticOpenGLDemo — HDR 디스플레이용 3D OpenGL 기본 데모

> 📘 원문 번역본: [HDRMinimalisticOpenGLDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/HDRMinimalisticOpenGLDemo.md)

HDR(High Dynamic Range) 디스플레이에서 MATLAB-OpenGL(`MOGL`) 툴박스로 최소한의 3D 장면과 텍스처 매핑 애니메이션(회전하는 지구)을 렌더링하는 데모입니다. 일반 `MinimalisticOpenGLDemo`에 `PsychImaging` HDR 설정과 HDR용 광원 세기를 추가한 버전입니다.

## 자주 쓰는 예시

```matlab
HDRMinimalisticOpenGLDemo;  % 정적 3D 도형 표시 후 키 입력 시 회전하는 지구 애니메이션 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `(없음)` | 입력 인자 없이 실행하는 데모 함수 | — |

## 주의할 점

- 스크립트 상단에서 `InitializeMatlabOpenGL`을 호출해야 하며, OpenGL 상수는 C의 첫 밑줄 대신 점 표기(`GL.DEPTH_TEST`)를 사용합니다.
- 3D 그리기는 반드시 `Screen('BeginOpenGL', window)`와 `Screen('EndOpenGL', window)` 사이에서 수행해야 표준 `Screen()` 명령과 충돌하지 않습니다.
- 기본 모드에서는 매 OpenGL 호출마다 자동 오류 검사를 수행해 오류가 나면 즉시 중단합니다. 성능을 높이려면 `InitializeMatlabOpenGL(0, 0)`으로 자동 검사를 끄고 필요 시 `glGetError`/`gluErrorString`으로 직접 검사합니다. 파일 위치는 `Psychtoolbox/PsychDemos/HDRMinimalisticOpenGLDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/HDRMinimalisticOpenGLDemo](https://psychtoolbox.org/docs/HDRMinimalisticOpenGLDemo) · 확인: 2026-12-26 · 관련: [MinimalisticOpenGLDemo](MinimalisticOpenGLDemo.md), [SimpleHDRDemo](SimpleHDRDemo.md), [PsychHDR](../PsychGLImageProcessing/PsychHDR.md), [BeginOpenGL](../Screen/BeginOpenGL.md), [EndOpenGL](../Screen/EndOpenGL.md)</sub>
