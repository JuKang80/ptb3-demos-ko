# Screen('GetOpenGLDrawMode') — 현재 OpenGL 렌더링 모드 조회

> 📘 원문 번역본: [Screen('GetOpenGLDrawMode') — 원문 충실 번역](../../docs-full-ko/Screen/GetOpenGLDrawMode.md)

현재 그리기가 활성화된 대상 창 핸들과 일반 2D `Screen` 그리기 상태인지 직접 OpenGL 렌더링 상태인지 반환합니다.

## 자주 쓰는 예시

```matlab
[targetWindow, isOpenGLRendering] = Screen('GetOpenGLDrawMode');
if isOpenGLRendering > 0
    Screen('EndOpenGL', targetWindow);  % OpenGL 렌더링 중이면 2D Screen 모드로 복귀
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| (없음) | 추가 인자 없이 호출합니다. | — |

반환값 `[targetwindow, IsOpenGLRendering]` 중 `targetwindow`는 현재 그리기가 활성화된 창 핸들(마지막으로 `Screen` 그리기를 실행했거나 현재 OpenGL 렌더링 대상인 창)이며, `IsOpenGLRendering`은 `0`이면 일반 2D `Screen` 그리기 모드, `0`보다 크면 OpenGL 직접 렌더링 모드입니다.

## 주의할 점

- `Screen('BeginOpenGL')`을 호출해 OpenGL 렌더링 모드로 진입한 상태에서만 `IsOpenGLRendering > 0`이 됩니다.
- OpenGL 직접 렌더링이 활성화된 상태에서 일반 2D `Screen` 명령을 실행하려면 먼저 `Screen('EndOpenGL', targetWindow)`으로 모드를 전환해야 합니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-GetOpenGLDrawMode](https://psychtoolbox.org/docs/Screen-GetOpenGLDrawMode) · 확인: 2026-12-25 · 관련: [BeginOpenGL](BeginOpenGL.md), [EndOpenGL](EndOpenGL.md), [SetOpenGLTexture](SetOpenGLTexture.md), [GetOpenGLTexture](GetOpenGLTexture.md)</sub>
