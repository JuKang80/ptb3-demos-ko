# Screen('SetOpenGLTexture') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-SetOpenGLTexture
> 확인 날짜: 2026-12-29
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('SetOpenGLTexture') — 외부 OpenGL 텍스처를 PTB 텍스처로 등록·갱신](../../docs/Screen/SetOpenGLTexture.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
[textureHandle rect] = Screen('SetOpenGLTexture', windowPtr, textureHandle, glTexid, target [, glWidth] [, glHeight] [, glDepth] [, textureShader][, specialFlags]);
```

외부 OpenGL 텍스처에 대한 정보를 제공하여 PTB에서 PTB 텍스처로 접근할 수 있게 합니다. `"windowPtr"`은 텍스처를 연결할 온스크린 창의 핸들입니다. `'textureHandle'`은 기존 PTB 텍스처의 Psychtoolbox 핸들이거나, 이 OpenGL 텍스처에 대해 완전히 새로운 PTB 텍스처를 생성해야 하는 경우 특수 값 `0` 또는 `[]`을 전달합니다. `glTexid`는 유효한 OpenGL 텍스처 객체의 OpenGL 텍스처 ID입니다. `'target'`은 텍스처의 유형입니다(예: `GL_TEXTURE_2D`). 선택적으로, 주어진 텍스처 객체에서 PTB가 자동 감지할 수 있는 값과 다르게 지정하려는 경우 의도한 텍스처의 너비(`glWidth`), 높이(`glHeight`), 픽셀 깊이(`glDepth`)를 전달할 수 있습니다.

`'textureShader'`(선택 사항): OpenGL GLSL 셰이더 프로그램의 핸들을 제공하면, `Screen('DrawTexture', ...);` 명령으로 이 텍스처를 그릴 때 해당 셰이더 프로그램이 실행(바인딩)되어 일반 텍스처 그리기 연산이 사용자 정의 알고리즘으로 대체됩니다. 이는 두 가지 목적에 유용합니다. a) 텍스처에 대한 매우 기본적인 실시간(on-the-fly) 이미지 처리. b) 절차적 셰이딩(procedural shading): 텍스처 행렬이 이미지를 직접 인코딩하는 대신, 그리기 시점에 실제 이미지를 계산하는 수식의 입력으로 쓰이는 픽셀별 매개변수만 담습니다. 예를 들어 가보 패치(Gabor patch)나 기타 표준 자극을 이미지로 정의하는 대신 그리기 시점에 평가되는 수학 공식으로 정의할 수 있습니다. `Screen('SetOpenGLTexture')` 명령을 사용하면 실제 데이터 행렬이 연결되지 않은 채 이러한 셰이더와 가상 크기만으로 구성되어 모든 콘텐츠가 실시간으로 생성되는 순수 가상 텍스처(purely virtual textures)를 만들 수 있습니다. 이러한 텍스처를 생성하려면 텍스처 콘텐츠를 알고리즘으로 생성할 `textureShader`와 가상 텍스처 크기인 `glWidth`, `glHeight`, `glDepth`를 제공하되, `glTexid` 텍스처 핸들은 `0`으로 설정하십시오.

`'specialFlags'`: 특수 선택적 텍스처 플래그입니다. 자세한 내용은 `Screen('MakeTexture')`의 도움말을 참고하십시오.

이 함수는 선택적으로 PTB 텍스처의 `textureHandle`과 정의 사각형(`rect`)을 반환합니다. 이 루틴을 사용하면 외부 OpenGL 코드가 PTB와 함께 사용할 텍스처를 PTB에 주입(inject)할 수 있습니다. OpenGL 텍스처에 대한 자세한 정보는 OpenGL 서적을 참고하십시오.

### 관련 항목 (See also)

[GetOpenGLTexture](GetOpenGLTexture.md)
