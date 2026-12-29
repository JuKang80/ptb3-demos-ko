# Screen('SetOpenGLTexture') — 외부 OpenGL 텍스처를 PTB 텍스처로 등록·갱신

> 📘 원문 번역본: [Screen('SetOpenGLTexture') — 원문 충실 번역](../../docs-full-ko/Screen/SetOpenGLTexture.md)

외부 OpenGL 코드에서 만든 OpenGL 텍스처를 Psychtoolbox 텍스처로 등록하거나 갱신해 `Screen('DrawTexture')` 등으로 그릴 수 있게 만듭니다. 선택적으로 PTB 텍스처 핸들 `textureHandle`과 정의 사각형 `rect`를 반환합니다.

## 자주 쓰는 예시

```matlab
[textureHandle, textureRect] = Screen('SetOpenGLTexture', window, 0, glTexId, glTexTarget);
Screen('SetOpenGLTexture', window, textureHandle, glTexId, glTexTarget, texWidth, texHeight);
[virtualTex, virtualRect] = Screen('SetOpenGLTexture', window, 0, 0, glTexTarget, 512, 512, 4, textureShader);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtr` | 텍스처를 연결할 온스크린 창 핸들 | 생략 불가 |
| `textureHandle` | 갱신할 기존 PTB 텍스처 핸들 (`0` 또는 `[]`이면 새 PTB 텍스처 생성) | 생략 불가 |
| `glTexid` | 유효한 OpenGL 텍스처 객체 ID (`0`이면 순수 가상 텍스처 생성) | 생략 불가 |
| `target` | OpenGL 텍스처 타입 (예: `GL_TEXTURE_2D`) | 생략 불가 |
| `glWidth`, `glHeight`, `glDepth` | 자동 감지 값 대신 수동 지정할 너비·높이·픽셀 깊이 | OpenGL 텍스처에서 자동 감지 |
| `textureShader` | `Screen('DrawTexture')` 호출 시 기본 그리기 대신 바인딩·실행할 GLSL 셰이더 프로그램 핸들 | 기본 텍스처 그리기 |
| `specialFlags` | 특수 텍스처 플래그 (`Screen('MakeTexture')` 참고) | 기본 텍스처 설정 |

## 주의할 점

- `textureShader`를 지정하면 즉석(on-the-fly) 영상 처리나, 텍스처 행렬을 픽셀별 수식 파라미터로 쓰는 절차적 셰이딩(예: 가보 패치 실시간 생성)을 구현할 수 있습니다.
- 실제 이미지 데이터 없이 셰이더와 가상 크기만으로 그리기 시점에 자극을 생성하는 순수 가상 텍스처(purely virtual texture)를 만들 때는 `glTexid`를 `0`으로 두고 `glWidth`, `glHeight`, `glDepth`, `textureShader`를 지정합니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-SetOpenGLTexture](https://psychtoolbox.org/docs/Screen-SetOpenGLTexture) · 확인: 2026-12-24 · 관련: [GetOpenGLTexture](GetOpenGLTexture.md), [MakeTexture](MakeTexture.md), [DrawTexture](DrawTexture.md)</sub>
