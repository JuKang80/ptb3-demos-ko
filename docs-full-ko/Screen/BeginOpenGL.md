# Screen('BeginOpenGL') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-BeginOpenGL
> 확인 날짜: 2026-12-29
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('BeginOpenGL') — 외부 OpenGL 직접 렌더링 시작](../../docs/Screen/BeginOpenGL.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
Screen('BeginOpenGL', windowPtr [, sharecontext=0]);
```

외부 OpenGL 코드가 창 `'windowPtr'`에 OpenGL 렌더링을 수행할 수 있도록 창을 준비합니다. 이를 통해 `Screen()`에 구현된 그리기 루틴 이외의 OpenGL 그리기 루틴을 사용하여 OpenGL 명령 실행으로 Psychtoolbox 온스크린 창 또는 오프스크린 창에 그릴 수 있습니다. 이 함수의 대표적인 사용처는 `mogl`(Richard F. Murray의 MATLAB용 OpenGL 래퍼), 새로운 Eyelink-Toolbox, 그리고 OpenGL 렌더링 루틴을 포함하는 서드파티 MATLAB MEX 파일입니다. 해당 창에 이러한 외부 그리기 명령을 사용하기 전에 반드시 이 명령을 한 번 호출해야 합니다. 그리기가 끝나면 반드시 `Screen('EndOpenGL', windowPtr);` 명령을 통해 PTB 렌더링으로 되돌려 놓아야 합니다.

보통은 선택적 플래그 `'sharecontext'`를 지정하지 않으며, 이 경우 PTB는 사용자 코드의 OpenGL 상태를 내부 상태로부터 자동으로 격리합니다. 그러나 `sharecontext=1`을 전달하면 PTB는 사용자 코드가 PTB의 내부 컨텍스트를 사용하고 영향을 미칠 수 있도록 허용합니다. 자신이 무엇을 하고 있는지 정확히 아는 경우에만 이 옵션을 사용하십시오. `sharecontext=2`를 전달하면 PTB는 사용자 전용 프라이빗 컨텍스트를 제공하되 해당 컨텍스트의 상태를 내부 상태와 동기화합니다. 드물게 필요하지만 편의를 위해 제공됩니다. 주의: `sharecontext=2`는 모든 운영체제와 GPU에서 지원되지 않으므로(예: OSX에서는 미지원) 가능하면 피하십시오.

컨텍스트 상태 격리는 성능과 기능에 심각한 영향을 주지 않는 선에서 가능한 한 엄격하게 이루어집니다. 모든 OpenGL 컨텍스트 상태는 분리되지만 두 가지 예외가 있습니다. 첫째, 프레임버퍼 바인딩(있는 경우)은 외부 코드가 PTB의 내부 프레임버퍼에 투명하게 렌더링할 수 있도록 항상 PTB와 동기화되며(`'EndOpenGL'`이나 다른 `Screen` 명령을 호출하면 `0`으로 재설정됨), 이는 이미징 파이프라인이 동작하기 위해 필요합니다. 둘째, 텍스처, 디스플레이 리스트(display lists), FBO, VBO, PBO 및 GLSL 셰이더 같은 리소스 역시 효율성 때문에 PTB와 사용자 코드 간에 공유됩니다. 두 가지 유형의 리소스 공유 모두 문제가 되지 않습니다. 초급 또는 중급 OpenGL 프로그래머라면 어차피 이러한 기능을 사용하지 않을 것이고, 전문가라면 충돌을 쉽게 방지하는 방법을 알고 있을 것이기 때문입니다.

### 관련 항목 (See also)

`EndOpenGL`, `SetOpenGLTexture`, `GetOpenGLTexture`, `moglcore`
