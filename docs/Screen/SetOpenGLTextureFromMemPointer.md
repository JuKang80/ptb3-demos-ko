# Screen('SetOpenGLTextureFromMemPointer') — C 메모리 포인터로 PTB 텍스처 직접 생성

> 📘 원문 번역본: [Screen('SetOpenGLTextureFromMemPointer') — 원문 충실 번역](../../docs-full-ko/Screen/SetOpenGLTextureFromMemPointer.md)

외부 C 코드(MEX 또는 Oct 파일)가 시스템 메모리 버퍼에 준비한 원시(raw) 이미지 데이터를 포인터로 직접 받아 Psychtoolbox 텍스처로 등록하거나 갱신합니다. 반환값 `[textureHandle, rect]`는 생성·갱신된 PTB 텍스처 핸들과 정의 사각형입니다.

## 자주 쓰는 예시

```matlab
[textureHandle, textureRect] = Screen('SetOpenGLTextureFromMemPointer', window, 0, imagePtr, imgWidth, imgHeight, 4);
Screen('SetOpenGLTextureFromMemPointer', window, textureHandle, imagePtr, imgWidth, imgHeight, 4, 1);  % 상하 반전 갱신
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtr` | 텍스처를 연결할 온스크린 창 핸들 | 생략 불가 |
| `textureHandle` | 갱신할 기존 PTB 텍스처 핸들 (`0` 또는 `[]`이면 새 PTB 텍스처 생성) | 생략 불가 |
| `imagePtr` | 원시 이미지 메모리 버퍼 시작 주소를 특수 인코딩한 C `(void*)` 포인터 | 생략 불가 |
| `width`, `height` | 이미지의 너비와 높이 | 생략 불가 |
| `depth` | 픽셀 깊이 (`1`: 1바이트 회색조, `2`: 회색조+알파, `3`: 3바이트 RGB, `4`: RGBA) | 생략 불가 |
| `upsidedown` | `1`이면 상하가 뒤집힌(수직 반전) 텍스처 생성 | `0` |
| `target` | 생성할 OpenGL 텍스처 타입 (예: `GL_TEXTURE_2D`) | 시스템 최적 포맷 자동 선택 (생략 권장) |
| `glinternalformat`, `gltype`, `extdataformat` | HDR 등 특수 텍스처용 내부 형식·타입·외부 데이터 형식 (하나라도 쓰면 3개 모두 지정 필수) | `depth` 기반 자동 처리 |
| `specialFlags` | 특수 텍스처 플래그 (`Screen('MakeTexture')` 참고) | 기본 텍스처 설정 |

## 주의할 점

- 매우 위험한 C 프로그래밍 전문가 전용 함수입니다. 잘못된 포인터나 크기·형식을 전달하면 Psychtoolbox와 MATLAB이 반드시 크래시합니다.
- `imagePtr`의 특수 포인터 인코딩 규격은 PTB 소스의 `Memorybuffer2Texture.c`·`Memorybuffer2TextureDemo.m`(GNU/Octave는 `Memorybuffer2Texture.cc`) 예제를 따릅니다.
- `glinternalformat`·`gltype`·`extdataformat` 중 하나라도 지정하면 세 인자를 모두 넘겨야 하며, 버퍼 데이터가 지정한 형식과 일치하는지 보장할 책임은 전적으로 호출자에게 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-SetOpenGLTextureFromMemPointer](https://psychtoolbox.org/docs/Screen-SetOpenGLTextureFromMemPointer) · 확인: 2026-12-25 · 관련: [SetOpenGLTexture](SetOpenGLTexture.md), [MakeTexture](MakeTexture.md)</sub>
