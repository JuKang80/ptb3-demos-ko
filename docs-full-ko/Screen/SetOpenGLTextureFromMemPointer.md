# Screen('SetOpenGLTextureFromMemPointer') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-SetOpenGLTextureFromMemPointer
> 확인 날짜: 2026-12-29
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('SetOpenGLTextureFromMemPointer') — C 메모리 포인터로 PTB 텍스처 직접 생성](../../docs/Screen/SetOpenGLTextureFromMemPointer.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
[textureHandle rect] = Screen('SetOpenGLTextureFromMemPointer', windowPtr, textureHandle, imagePtr, width, height, depth [, upsidedown][, target][, glinternalformat][, gltype][, extdataformat][, specialFlags]);
```

위험(DANGEROUS)! C 프로그래밍 전문가 전용! 일반 사용자는 사용하지 마십시오! 시스템 메모리 버퍼에 대한 포인터로 제공된 원시(raw) 이미지 데이터를 Psychtoolbox 텍스처로 변환합니다.

주의(CAUTION): 이 하위 함수에 잘못된 인자를 전달하면 Psychtoolbox와 MATLAB이 반드시 충돌(crash)합니다! `"windowPtr"`은 텍스처를 연결할 온스크린 창의 핸들입니다. `'textureHandle'`은 새 원시 픽셀 데이터로 갱신할 기존 PTB 텍스처의 Psychtoolbox 핸들이거나, 원시 픽셀 데이터로부터 완전히 새로운 PTB 텍스처를 생성해야 하는 경우 특수 값 `0` 또는 `[]`을 전달합니다. `'imagePtr'`은 원시 이미지 데이터가 들어 있는 메모리 버퍼의 시작을 가리키는 C 프로그래밍 언어의 `(void*)` 메모리 포인터입니다. 이 포인터는 특수한 방식으로 인코딩해야 합니다. 이를 올바르게 수행하는 최소 예제는 `Memorybuffer2Texture.c`와 `Memorybuffer2TextureDemo.m`의 소스 코드를 참고하십시오. `Memorybuffer2Texture.cc`는 GNU/Octave에서 동일한 작업을 수행하는 방법을 보여 줍니다. 선택적 매개변수 `'target'`은 생성할 텍스처 객체의 유형입니다(예: `GL_TEXTURE_2D`). 일반적으로는 생략하여 PTB가 시스템에 최적인 텍스처 형식을 선택하도록 두면 됩니다. `'width'`와 `'height'`는 이미지의 너비와 높이입니다. `'depth'`는 이미지의 깊이(채널 수)입니다. `1`은 픽셀당 1바이트인 그레이스케일 이미지, `3`은 픽셀당 3바이트인 RGB 트루컬러(truecolor) 이미지이며, `2`와 `4`는 각각 `1`과 `3`에 알파(투명도) 채널용 1바이트가 추가된 형식입니다. 선택적 플래그 `'upsidedown'`을 `1`로 설정하면(기본값 `0`) 상하가 반전된(수직 방향으로 뒤집힌) 텍스처를 생성합니다. `'glinternalformat'`, `'gltype'`, `'extdataformat'`은 모두 선택 사항이지만, 이 중 하나를 지정하면 셋 모두를 함께 지정해야 합니다. 이 경우 PTB는 입력 데이터가 `'gltype'` 타입이고 `'extdataformat'` 수치 데이터 형식이라고 가정하여 정확히 지정한 내부 형식(`glinternalformat`)의 OpenGL 텍스처를 생성합니다. 올바른 형식의 데이터를 전달할 책임은 전적으로 사용자에게 있습니다. 이 옵션은 주로 고동적범위(HDR) 텍스처 이미지나 기타 특수한 텍스처 형식을 주입하는 데 유용합니다.

`'specialFlags'`: 특수 선택적 텍스처 플래그입니다. 자세한 내용은 `Screen('MakeTexture')`의 도움말을 참고하십시오.

이 함수는 PTB 텍스처의 `textureHandle`과 정의 사각형(`rect`)을 반환합니다. 이 루틴을 사용하면 외부 C 코드(MEX 또는 Oct 파일)가 원시 이미지 데이터를 텍스처로 PTB에 주입할 수 있습니다.

### 관련 항목 (See also)

[SetOpenGLTexture](SetOpenGLTexture.md), [MakeTexture](MakeTexture.md)
