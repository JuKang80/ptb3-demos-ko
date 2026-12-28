# Screen('EndOpenGL') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-EndOpenGL
> 확인 날짜: 2026-12-29
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('EndOpenGL') — 외부 OpenGL 직접 렌더링 종료](../../docs/Screen/EndOpenGL.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
Screen('EndOpenGL', windowPtr);
```

외부 OpenGL 코드에 의한 OpenGL 렌더링을 종료하고, 창 `'windowPtr'`에 2D 그리기를 수행할 수 있도록 준비합니다.

이 함수는 `Screen('BeginOpenGL')`의 짝이 되는 함수입니다. MATLAB에서 외부 OpenGL 그리기를 활성화하기 위해 `Screen('BeginOpenGL')`을 사용했다면, 다른 창에 그리려고 하거나 `Screen` 명령을 사용하려고 할 때 해당 창 작업을 마친 직후 **반드시** `Screen('EndOpenGL')`을 호출해야 합니다. 이 명령을 생략하면 Psychtoolbox가 스크립트를 중단합니다.

### 관련 항목 (See also)

[BeginOpenGL](BeginOpenGL.md), `SetOpenGLTexture`, `GetOpenGLTexture`, `moglcore`
