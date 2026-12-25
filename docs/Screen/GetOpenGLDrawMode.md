# Screen('GetOpenGLDrawMode')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-GetOpenGLDrawMode
- **확인 날짜**: 2026-12-25
- **번역 범위**: 공식 `Screen('GetOpenGLDrawMode')` 문서 전체 요약·재구성 (호출 시그니처, `targetwindow`·`IsOpenGLRendering` 반환값 의미, 일반 2D `Screen` 그리기 모드와 OpenGL 렌더링 모드 판별 기준, 관련 함수). 단, 열린 창이 없을 때 `targetwindow` 반환값, `IsOpenGLRendering`이 `0`보다 클 때의 정확한 정수값 및 음수 반환 가능 여부, `Screen('EndOpenGL')` 직후의 반환 상태는 원문 미기재(`미확인`).

## 개요

`Screen('GetOpenGLDrawMode')`는 현재 OpenGL 렌더링 상태에 대한 정보를 반환하는 `Screen` 하위 명령입니다. 현재 그리기가 활성화된 대상 창 핸들과 일반 2D `Screen` 그리기 상태인지 직접 OpenGL 렌더링 상태인지를 확인할 수 있습니다.

```matlab
[targetwindow, IsOpenGLRendering] = Screen('GetOpenGLDrawMode');
```

## 반환값

| 반환값 | 설명 |
|---|---|
| `targetwindow` | 현재 그리기가 활성화된 창의 창 핸들. 즉, `Screen` 그리기 명령이 마지막으로 그린 창이거나 현재 OpenGL 렌더링 명령의 대상이 되는 창을 가리킴 |
| `IsOpenGLRendering` | 현재 렌더링 모드 지시자. `0`과 같으면 일반 2D `Screen` 그리기가 활성 상태이고, `0`보다 크면 원문 그대로 Matlab OpenGL 그리기가 활성 상태임을 뜻함(즉, `Screen('BeginOpenGL');` 명령이 실행되어 OpenGL 코드가 `targetwindow`에 그릴 수 있는 상태) |

- **[역주]** 원문에 다음과 같은 표기 특이점이 있습니다:
  1. `"ie. a Screen('BeginOpenGL'); command"`의 `"ie."`는 표준 약어 `i.e.,`에서 첫 번째 마침표와 뒤 쉼표가 누락된 표기입니다.
  2. `"Matlab OpenGL drawing"`은 `MATLAB` 대신 `Matlab`으로 표기했으며, GNU Octave 환경에서의 동작 여부는 별도로 적지 않았습니다.
  3. 문서 하단 `See also` 제목이 `###See also:`로 공백 없이 작성되어 공식 웹 페이지에서도 마크다운 제목으로 파싱되지 않고 문자열 그대로 표시됩니다.

## 동작 요약

- **`IsOpenGLRendering == 0`**: 일반 2D `Screen` 그리기 모드가 활성화된 상태입니다.
- **`IsOpenGLRendering > 0`**: `Screen('BeginOpenGL')`이 실행되어 OpenGL 렌더링 모드가 활성화된 상태이며, OpenGL 코드로 `targetwindow`에 직접 그릴 수 있습니다.

## 원문 미확인 사항

- 열린 창(**온스크린 창** 또는 오프스크린 창)이 없거나 아직 그리기 명령이 한 번도 실행되지 않았을 때 `targetwindow`의 반환값: `미확인`
- `IsOpenGLRendering`이 `0`보다 큰 경우 반환되는 구체적 정수값(예: 항상 `1`인지 여부) 및 음수 반환 가능 여부: `미확인`
- `Screen('EndOpenGL')` 호출 직후 `targetwindow` 유지 여부와 `IsOpenGLRendering`의 정확한 전환 시점: `미확인`

## 관련 함수

- `BeginOpenGL`, `EndOpenGL`, `SetOpenGLTexture`, `GetOpenGLTexture`, `moglcore`
