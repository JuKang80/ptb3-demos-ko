# Screen('EndOpenGL') — 외부 OpenGL 직접 렌더링 종료

> 📘 원문 번역본: [Screen('EndOpenGL') — 원문 충실 번역](../../docs-full-ko/Screen/EndOpenGL.md)

`Screen('BeginOpenGL')`로 시작한 외부 OpenGL 렌더링을 종료하고, 창이 다시 Psychtoolbox의 2D `Screen` 그리기 명령을 받을 수 있도록 복귀시킵니다.

## 자주 쓰는 예시

```matlab
Screen('BeginOpenGL', window);
% 외부 OpenGL 그리기 명령 실행
Screen('EndOpenGL', window);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtr` | 외부 OpenGL 렌더링을 종료할 대상 창 핸들 | 생략 불가 |

## 주의할 점

- `Screen('BeginOpenGL')`을 호출한 뒤 다른 창에 그리거나 다시 `Screen` 명령을 호출하기 전에는 반드시 `Screen('EndOpenGL', windowPtr)`을 먼저 호출해야 합니다.
- 이 호출을 생략한 채 `Screen` 명령을 실행하면 Psychtoolbox가 스크립트 실행을 중단합니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-EndOpenGL](https://psychtoolbox.org/docs/Screen-EndOpenGL) · 확인: 2026-12-24 · 관련: [BeginOpenGL](BeginOpenGL.md), [SetOpenGLTexture](SetOpenGLTexture.md), [GetOpenGLTexture](GetOpenGLTexture.md)</sub>
