# Screen('GetOpenGLTexture') — PTB 텍스처의 OpenGL 텍스처 정보 조회

> 📘 원문 번역본: [Screen('GetOpenGLTexture') — 원문 충실 번역](../../docs-full-ko/Screen/GetOpenGLTexture.md)

Psychtoolbox 텍스처(`textureHandle`)에 대응하는 OpenGL 텍스처 ID와 타깃을 반환합니다. 선택적으로 PTB 텍스처 좌표 `(x, y)`에 대응하는 OpenGL 텍스처 좌표 `(texcoord_u, texcoord_v)`도 함께 매핑합니다.

## 자주 쓰는 예시

```matlab
[glTexId, glTexTarget, texCoordU, texCoordV] = Screen('GetOpenGLTexture', window, stimulusTexture, 100, 100);
glBindTexture(glTexTarget, glTexId);   % 조회한 OpenGL 텍스처 활성화 및 바인딩
glTexCoord2d(texCoordU, texCoordV);    % 다음 정점에 텍스처 픽셀 (100, 100) 매핑
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtr` | 텍스처를 조회할 대상 온스크린 창 핸들 | 생략 불가 |
| `textureHandle` | OpenGL 정보를 조회할 Psychtoolbox 텍스처 핸들 | 생략 불가 |
| `x`, `y` | OpenGL 텍스처 좌표로 변환할 PTB 텍스처 픽셀 좌표 | 좌표 변환 생략 |

반환값 `[gltexid, gltextarget, texcoord_u, texcoord_v]`는 각각 바인딩용 OpenGL 텍스처 ID, 텍스처 타깃 유형, 입력 좌표 `(x, y)`에 대응하는 OpenGL 텍스처 좌표입니다.

## 주의할 점

- 호출 직후 요청한 텍스처에 맞는 OpenGL 렌더링 컨텍스트가 자동으로 활성화되므로 `glBindTexture`·`glTexCoord2d` 같은 OpenGL 명령을 바로 사용할 수 있습니다.
- 반대로 외부 OpenGL 텍스처를 PTB 텍스처 핸들로 등록하거나 가상 텍스처를 만들 때는 `Screen('SetOpenGLTexture')`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-GetOpenGLTexture](https://psychtoolbox.org/docs/Screen-GetOpenGLTexture) · 확인: 2026-12-24 · 관련: [SetOpenGLTexture](SetOpenGLTexture.md), [BeginOpenGL](BeginOpenGL.md), [EndOpenGL](EndOpenGL.md)</sub>
