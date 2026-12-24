# Screen('SetOpenGLTexture')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-SetOpenGLTexture
- **확인 날짜**: 2026-12-24
- **번역 범위**: 공식 `Screen('SetOpenGLTexture')` 문서 전체 요약·재구성 (외부 OpenGL **텍스처**를 PTB **텍스처**로 등록·갱신, 크기·픽셀 깊이 수동 지정, `textureShader` 기반 즉석 영상 처리·절차적 셰이딩 및 `glTexid = 0` 순수 가상 텍스처 생성, `specialFlags`, 반환값). 단, 선택 인자 생략 시 기본값, 가상 텍스처 생성 시 요구되는 `target` 값, `rect` 좌표 형식 및 `Screen('Close')` 시 외부 OpenGL 객체 삭제 여부는 원문 미기재(`미확인`).

## 개요

`Screen('SetOpenGLTexture')`는 외부 OpenGL 코드에서 생성한 OpenGL **텍스처** 정보를 Psychtoolbox에 전달해 PTB **텍스처**로 사용할 수 있도록 등록하거나 갱신합니다. 원문 그대로 외부 OpenGL **텍스처**를 PTB에서 접근 가능하게(`"make it acessible for PTB as PTB texture."`) 만들어 주며, 선택적으로 PTB **텍스처** 핸들 `textureHandle`과 정의 사각형 `rect`를 반환합니다.

```matlab
[textureHandle rect] = Screen('SetOpenGLTexture', windowPtr, textureHandle, glTexid, target [, glWidth] [, glHeight] [, glDepth] [, textureShader][, specialFlags]);
```

- **[역주]** 원문에 `"acessible"`(`accessible`의 오타)이 있으며, 시그니처 끝부분 `[, textureShader][, specialFlags]` 사이에 공백이 빠져 있습니다.

## 주요 인자

- **`windowPtr`**: 원문 그대로 **텍스처**를 연결할 **온스크린 창** 핸들입니다(`"PTB texture.”windowPtr”"`).
  - **[역주]** 원문에서 앞 문장의 마침표(`.`)와 `"windowPtr"` 사이에 공백이 누락되었고, 다른 인자명과 달리 `windowPtr`만 큰따옴표로 감싸져 있습니다.
- **`textureHandle`**: 기존 PTB **텍스처** 핸들을 넘겨 해당 텍스처를 갱신하거나, 완전히 새로운 PTB **텍스처**를 만들려면 특수값 `0` 또는 `[]`를 전달합니다.
- **`glTexid`**: 유효한 OpenGL **텍스처** 객체의 OpenGL texture ID입니다. (순수 가상 **텍스처** 생성 시에는 `0`으로 지정)
- **`target`**: **텍스처** 타입입니다(예: `GL_TEXTURE_2D`).
  - **[역주]** 원문에 `"(e.g., GL_TEXTURE_2D) Optionally"`로 문장 끝 마침표(`.`)가 빠져 있습니다.
- **`glWidth`, `glHeight`, `glDepth`** (선택): PTB가 주어진 **텍스처** 객체에서 자동 감지(autodetect)하는 값과 다른 너비, 높이, 픽셀 깊이(pixeldepth)를 지정하고 싶을 때 전달합니다.
- **`textureShader`** (선택): OpenGL GLSL **셰이더** 프로그램 핸들을 전달하면 `Screen('DrawTexture', ...)`로 그릴 때 기본 텍스처 그리기 대신 해당 **셰이더**가 바인딩·실행됩니다.
  - **용도 a) 즉석(on-the-fly) 영상 처리**: **텍스처**에 대한 기본적인 실시간 영상 처리 수행.
  - **용도 b) 절차적 셰이딩(procedural shading)**: 원문 그대로 **텍스처** 행렬이 실제 이미지 대신 수식 계산용 픽셀별 파라미터만 담고(`"only per-pixel parameters is input for some formula"`), 가보 패치(gabor patch) 같은 자극을 그리기 시점에 수학 공식으로 평가해 생성.
  - **순수 가상 텍스처(purely virtual textures) 생성**: 원문 그대로 실제 데이터 행렬 없이 **셰이더**와 가상 크기만으로 구성되어(`"purely virtual textures, that only consist of such a shader and some virtual size, but don't have any real data matrix associated with it"`) 모든 내용이 그리기 시점에 즉석 생성되는 가상 **텍스처**를 만들 수 있습니다. 알고리즘으로 내용을 생성할 `textureShader`와 가상 크기(`glWidth`, `glHeight`, `glDepth`)를 지정하고 `glTexid`를 `0`으로 설정합니다.
  - **[역주]** 원문에 `"only per-pixel parameters is input"`(문맥상 `as input`의 오타 또는 수 불일치)과 복수 선행사 `textures`를 단수 대명사 `"it"`(`them`이 맞음)으로 받은 문법 오류가 있습니다.
- **`specialFlags`** (선택): 특수 선택 **텍스처** 플래그입니다. 자세한 내용은 `Screen('MakeTexture')` 도움말을 참고합니다.

## 반환값

- **`textureHandle`** (선택): 생성 또는 갱신된 PTB **텍스처** 핸들.
- **`rect`** (선택): 해당 **텍스처**의 정의 사각형(defining rectangle).

## 원문 미확인 사항

- `glWidth`, `glHeight`, `glDepth`, `textureShader`, `specialFlags` 생략 시 명시적 기본값(가상 텍스처가 아닐 때 크기·깊이는 자동 감지된다고만 기재): `미확인`
- 순수 가상 **텍스처**(`glTexid = 0`) 생성 시 `target` 인자에 전달해야 하는 구체적 상수값: `미확인`
- 반환값 `rect`의 정확한 좌표 표현 형식(예: `[0 0 width height]` 여부): `미확인`
- 외부에서 주입한 **텍스처**를 `Screen('Close')`로 닫을 때 원본 OpenGL `glTexid` 객체도 함께 삭제되는지 여부: `미확인`

## 관련 함수

- `GetOpenGLTexture`
