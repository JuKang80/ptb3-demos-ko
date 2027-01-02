# SpinningMovieCube — 동영상 텍스처 3D 큐브 데모

> 📘 원문 번역본: [SpinningMovieCube — 원문 충실 번역](../../docs-full-ko/PsychDemos/SpinningMovieCube.md)

OpenGL 명령과 Psychtoolbox 동영상 재생 함수를 결합해, 6면에 QuickTime 동영상이 재생되는 회전 3D 큐브를 보여 주는 데모입니다. 아무 키나 누르면 종료합니다.

## 자주 쓰는 예시

```matlab
SpinningMovieCube;  % 6면에 동영상이 재생되는 3D 회전 큐브 데모 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(인자 없음)* | 호출 인자 없이 기본 동영상 3D 큐브 데모 실행 | — |

## 주의할 점

- 기본 3D OpenGL 구현 구조는 `SpinningCubeDemo`와 거의 같으므로, `SpinningCubeDemo`를 먼저 이해한 뒤 이 코드를 살펴보는 것이 좋습니다.
- 루프에서 매 프레임 동영상으로부터 가져온 PTB Texture를 `Screen('GetOpenGLTexture')`로 표준 OpenGL 텍스처로 변환해 회전하는 큐브의 6면에 매핑합니다.
- 파일 위치는 `Psychtoolbox/PsychDemos/OpenGL4MatlabDemos/SpinningMovieCube.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/SpinningMovieCube](https://psychtoolbox.org/docs/SpinningMovieCube) · 확인: 2026-12-26 · 관련: [SpinningCubeDemo](SpinningCubeDemo.md), [GetOpenGLTexture](../Screen/GetOpenGLTexture.md), [BeginOpenGL](../Screen/BeginOpenGL.md), [EndOpenGL](../Screen/EndOpenGL.md), [OpenGL4MatlabDemos](OpenGL4MatlabDemos.md)</sub>
