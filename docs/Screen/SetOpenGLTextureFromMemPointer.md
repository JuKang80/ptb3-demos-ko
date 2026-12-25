# Screen('SetOpenGLTextureFromMemPointer')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-SetOpenGLTextureFromMemPointer
- **확인 날짜**: 2026-12-25
- **번역 범위**: 공식 `Screen('SetOpenGLTextureFromMemPointer')` 문서 전체 요약·재구성 (C 전문가 전용 위험 경고, 호출 시그니처, `windowPtr`·`textureHandle`·`imagePtr`·`width`·`height`·`depth`·`upsidedown`·`target`·`glinternalformat`/`gltype`/`extdataformat`·`specialFlags` 인자, 참조 C/Octave 예제 파일, 반환값 `textureHandle`·`rect`). 단, `imagePtr` 인코딩 상세 규격, 생략 가능한 OpenGL 포맷 인자 기본값, 커스텀 포맷 지정 시 `depth` 처리 및 호출 후 원본 메모리 버퍼 해제 시점은 원문 미기재(`미확인`).

## 개요

`Screen('SetOpenGLTextureFromMemPointer')`는 시스템 메모리 버퍼의 포인터로 제공된 원시(raw) 이미지 데이터를 Psychtoolbox **텍스처**로 변환하는 하위 명령입니다. 외부 C 코드(MEX 파일 또는 Oct 파일)에서 원시 이미지 데이터를 PTB **텍스처**로 직접 주입할 때 사용합니다.

> **주의 (원문 경고)**: 매우 위험한 함수로 **C 프로그래밍 전문가 전용**입니다(`"DANGEROUS! C-PROGRAMMING EXPERTS ONLY! OTHERS STAY AWAY!"`). 잘못된 인자를 전달하면 Psychtoolbox와 MATLAB이 **반드시 크래시**합니다.

```matlab
[textureHandle rect] = Screen('SetOpenGLTextureFromMemPointer', windowPtr, textureHandle, imagePtr, width, height, depth [, upsidedown][, target][, glinternalformat][, gltype][, extdataformat][, specialFlags]);
```

- **[역주]** 원문 시그니처에서 선택 인자 대괄호 사이(`[, upsidedown][, target][, glinternalformat][, gltype][, extdataformat][, specialFlags]`)에 공백이 생략되어 있습니다. 또한 본문 인자 설명에서는 `target`을 `width`보다 먼저, `upsidedown`을 `depth` 뒤에 배치해 시그니처 순서와 어긋나므로 실제 호출 시에는 위 시그니처의 인자 순서를 따라야 합니다.

## 인자

| 인자 | 구분 | 기본값 | 설명 |
|---|---|---|---|
| `windowPtr` | 필수 | — | **텍스처**를 연결할 **온스크린 창** 핸들 |
| `textureHandle` | 필수 | — | 새 원시 픽셀 데이터로 갱신할 기존 PTB **텍스처** 핸들, 또는 완전히 새로운 PTB **텍스처**를 생성하려면 특수값 `0` 또는 `[]` |
| `imagePtr` | 필수 | — | 원시 이미지 데이터가 담긴 메모리 버퍼 시작 주소를 가리키는 C 언어 `(void*)` 포인터. 특수 방식으로 인코딩해야 함(아래 참고 예제 확인) |
| `width`, `height` | 필수 | — | 이미지의 너비와 높이 |
| `depth` | 필수 | — | 이미지 픽셀 깊이: `1` = 픽셀당 1바이트 회색조(greyscale), `2` = 회색조 + 1바이트 알파(투명도) 채널, `3` = 원문 그대로 픽셀당 3바이트 RGB 트루컬러(`"a RGB truecolor image"`), `4` = RGB + 1바이트 알파 채널 |
| `upsidedown` | 선택 | `0` | `1`로 설정하면 상하가 뒤집힌(수직 반전된) **텍스처** 생성 |
| `target` | 선택 | 시스템 최적 자동 선택 | 생성할 **텍스처** 객체 타입(예: `GL_TEXTURE_2D`). 일반적으로 생략해 PTB가 시스템에 최적인 **텍스처** 포맷을 선택하도록 두는 것을 권장 |
| `glinternalformat`, `gltype`, `extdataformat` | 선택 (3개 일괄 지정) | — | 하나라도 지정하면 **세 인자를 모두 지정**해야 함. 입력 데이터가 `gltype` 타입과 `extdataformat` 수치 데이터 형식이라고 가정하고 정확히 `glinternalformat` 내부 형식의 OpenGL **텍스처**를 생성. 올바른 데이터 형식 보장 책임은 전적으로 호출자에게 있음. 주로 HDR **텍스처** 이미지나 기타 특수 **텍스처** 포맷 주입에 활용 |
| `specialFlags` | 선택 | — | 특수 선택 **텍스처** 플래그(`Screen('MakeTexture')` 도움말 참고) |

- **`imagePtr` 인코딩 참고 예제**: `imagePtr`을 올바르게 인코딩하는 최소 예제는 `Memorybuffer2Texture.c`와 `Memorybuffer2TextureDemo.m` 소스를 참고하며, GNU/Octave 환경에서는 `Memorybuffer2Texture.cc`를 참고합니다.
- **[역주]** 원문에 다음과 같은 표기·문법 특이점이 있습니다:
  1. 다른 인자명은 모두 작은따옴표(`'textureHandle'` 등)로 감쌌으나 `"windowPtr"`만 큰따옴표를 사용했습니다.
  2. `"a RGB truecolor image"`는 발음상 모음으로 시작하므로 `"an RGB truecolor image"`가 표준입니다.

## 반환값

- **`textureHandle`**: 생성 또는 갱신된 PTB **텍스처** 핸들
- **`rect`**: 해당 **텍스처**의 정의 사각형(defining rectangle)

## 원문 미확인 사항

- `imagePtr`의 구체적 포인터 인코딩 규격(원문은 `Memorybuffer2Texture.c` / `.cc` / `Memorybuffer2TextureDemo.m` 소스 코드 참조만 안내): `미확인`
- `target`, `glinternalformat`, `gltype`, `extdataformat`, `specialFlags` 생략 시 정확한 내부 기본값: `미확인`
- `glinternalformat`·`gltype`·`extdataformat`을 명시했을 때 `depth` 인자의 적용 또는 무시 여부: `미확인`
- 반환값 `rect`의 정확한 좌표 형식 및 함수 반환 직후 호출자가 원본 시스템 메모리 버퍼를 즉시 해제해도 안전한지 여부: `미확인`

## 관련 함수

- `SetOpenGLTexture`, `MakeTexture`
