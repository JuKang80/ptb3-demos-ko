# Screen('GetOpenGLTexture') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-GetOpenGLTexture
> 확인 날짜: 2026-12-29
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('GetOpenGLTexture') — PTB 텍스처의 OpenGL 텍스처 정보 조회](../../docs/Screen/GetOpenGLTexture.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
[ gltexid gltextarget texcoord_u texcoord_v ] =Screen('GetOpenGLTexture', windowPtr, textureHandle [, x][, y]);
```

Psychtoolbox 텍스처에 대응하는 OpenGL 텍스처 정보를 반환합니다.

`"windowPtr"`는 텍스처 정보를 반환할 온스크린 창의 핸들입니다. `'textureHandle'`은 요청한 텍스처의 Psychtoolbox 핸들입니다. 선택적으로 Psychtoolbox 텍스처 좌표 `(x, y)`를 전달하여 이에 대응하는 올바른 OpenGL 텍스처 좌표로 매핑받을 수 있습니다.

반환값은 다음과 같습니다.

- `'gltexid'`: 텍스처를 바인딩(binding)하기 위한 OpenGL 텍스처 ID
- `'gltextarget'`: 사용할 OpenGL 텍스처 타깃 유형
- `'texcoord_u'` 및 `'texcoord_v'`: `'x'`와 `'y'`에 대응하는 OpenGL 텍스처 좌표

이 루틴을 호출한 직후에는 요청한 텍스처에 해당하는 올바른 OpenGL 렌더링 컨텍스트가 사용 가능하도록 활성화됩니다.

사용 예시는 다음과 같습니다.

```matlab
glBindTexture(gltextarget, gltexid); % 요청한 텍스처 활성화 및 바인딩
glTexCoord2d(texcoord_u, texcoord_v); % 다음 정점(vertex)에 텍스처 픽셀 (x, y) 할당
```

더 자세한 내용은 OpenGL 관련 서적을 참고하십시오.

### 관련 항목 (See also)

`SetOpenGLTexture`
