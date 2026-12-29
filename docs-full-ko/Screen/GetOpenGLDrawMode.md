# Screen('GetOpenGLDrawMode') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-GetOpenGLDrawMode
> 확인 날짜: 2026-12-29
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('GetOpenGLDrawMode') — 현재 OpenGL 렌더링 모드 조회](../../docs/Screen/GetOpenGLDrawMode.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
[targetwindow, IsOpenGLRendering] = Screen('GetOpenGLDrawMode');
```

현재 OpenGL 렌더링 상태에 대한 정보를 반환합니다.

`'targetwindow'`는 현재 그리기가 활성화된 창의 핸들입니다. 즉, 마지막으로 `Screen` 그리기 명령이 그린 창이거나, 현재 OpenGL 렌더링 명령의 대상인 창입니다.

`'IsOpenGLRendering'`이 `0`이면 일반 2D `Screen` 그리기가 활성화된 상태입니다. `0`보다 크면 MATLAB OpenGL 그리기가 활성화된 상태이며, 즉 `Screen('BeginOpenGL');` 명령이 실행되어 OpenGL 코드가 `'targetwindow'`에 그릴 수 있는 상태입니다.

### 관련 항목 (See also)

[BeginOpenGL](BeginOpenGL.md), [EndOpenGL](EndOpenGL.md), `SetOpenGLTexture`, [GetOpenGLTexture](GetOpenGLTexture.md), `moglcore`
