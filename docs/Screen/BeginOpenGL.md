# Screen('BeginOpenGL') — 외부 OpenGL 직접 렌더링 시작

> 📘 원문 번역본: [Screen('BeginOpenGL') — 원문 충실 번역](../../docs-full-ko/Screen/BeginOpenGL.md)

`mogl`, `Eyelink-Toolbox`, 서드파티 MEX 파일 같은 외부 OpenGL 코드가 Psychtoolbox 창에 직접 그릴 수 있도록 렌더링 상태를 전환합니다.

## 자주 쓰는 예시

```matlab
Screen('BeginOpenGL', win);
% 외부 OpenGL 그리기 명령 실행
Screen('EndOpenGL', win);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtr` | 외부 OpenGL로 그릴 온스크린 창 또는 오프스크린 창 핸들 | 생략 불가 |
| `sharecontext` | 컨텍스트 격리 모드 (`0`: PTB와 자동 격리, `1`: PTB 내부 컨텍스트 직접 사용, `2`: 전용 컨텍스트 + 상태 동기화) | `0` |

## 주의할 점

- 외부 OpenGL 그리기가 끝나면 반드시 `Screen('EndOpenGL', windowPtr)`을 호출해 Psychtoolbox 렌더링 상태로 복귀해야 합니다.
- 일반적인 경우 기본값 `sharecontext = 0`을 사용합니다. `1`은 PTB 내부 동작을 정확히 이해할 때만 쓰고, `2`는 macOS 등 미지원 OS·GPU가 많아 피합니다.
- 상태를 격리하더라도 프레임버퍼 바인딩은 PTB와 동기화되며(`EndOpenGL`·다른 `Screen` 호출 시 `0` 초기화), 텍스처·디스플레이 리스트·FBO·VBO·PBO·GLSL 셰이더 같은 GPU 리소스는 PTB와 공유합니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-BeginOpenGL](https://psychtoolbox.org/docs/Screen-BeginOpenGL) · 확인: 2026-12-24 · 관련: [EndOpenGL](EndOpenGL.md), [SetOpenGLTexture](SetOpenGLTexture.md), [GetOpenGLTexture](GetOpenGLTexture.md)</sub>
