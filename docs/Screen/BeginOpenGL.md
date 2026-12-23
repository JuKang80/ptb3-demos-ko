# Screen('BeginOpenGL')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-BeginOpenGL
- **확인 날짜**: 2026-12-24
- **번역 범위**: 공식 `Screen('BeginOpenGL')` 문서 전체 요약·재구성 (외부 OpenGL 렌더링 진입 및 `EndOpenGL` 복귀 의무, `sharecontext` 0·1·2 모드, 컨텍스트 상태 격리와 2가지 예외 사항). 단, `sharecontext`의 비유효 값 처리 및 `sharecontext=2` 지원 OS·GPU 전체 목록은 원문 미기재(`미확인`).

## 개요

`Screen('BeginOpenGL')`은 외부 OpenGL 코드가 `windowPtr`에 직접 렌더링할 수 있도록 창을 준비합니다. 이를 통해 `Screen()` 내장 함수 외의 외부 OpenGL 그리기 루틴으로 Psychtoolbox의 **온스크린 창** 또는 오프스크린 창에 OpenGL 명령을 실행해 그릴 수 있습니다.

```matlab
Screen('BeginOpenGL', windowPtr [, sharecontext=0]);
```

- 원문 그대로 대표적인 활용 대상으로는 `mogl`(Richard F. Murrays OpenGL for Matlab wrapper), 새 `Eyelink-Toolbox`, 그리고 OpenGL 렌더링 루틴을 포함한 서드파티 Matlab MEX 파일 등이 있습니다.
  - **[역주]** 원문에 `"allows to use"`(비표준 어법, `allows you to use` 또는 `allows using`), `"Richard F. Murrays"`(소유격 아포스트로피 누락, `Murray's`), `"Matlab"`(공식 표기 `MATLAB`)이 있습니다.

## 호출 쌍 및 필수 규칙

- 해당 창에 외부 OpenGL 그리기 명령을 실행하기 전에 반드시 `Screen('BeginOpenGL', windowPtr, ...)`를 한 번 호출해야 합니다.
- 외부 OpenGL 그리기가 끝나면 반드시 `Screen('EndOpenGL', windowPtr);`를 호출해 Psychtoolbox의 렌더링 상태로 복귀해야 합니다.

## 컨텍스트 공유 모드 (`sharecontext`)

| `sharecontext` | 동작 | 주의사항 |
|---|---|---|
| `0` (**기본값**, 생략 시) | 사용자 코드의 OpenGL 상태를 PTB 내부 상태와 자동으로 격리 | 일반적인 권장 설정 |
| `1` | 사용자 코드가 PTB의 내부 컨텍스트를 직접 사용하고 변경할 수 있도록 허용 | 내부 동작을 정확히 이해한 경우에만 사용 |
| `2` | 사용자 전용 컨텍스트를 제공하되, 상태를 PTB 내부 상태와 동기화 | 드물게만 필요하며, 모든 OS와 GPU(예: `OSX`)에서 지원되지 않으므로 가급적 회피 |

- **[역주]** 원문에 `"PTBs internal context"`, `"PTBs internal framebuffers"`처럼 소유격 아포스트로피가 빠진 표기(`PTB's`)가 반복되며, `"Seldomly"`(비표준 부사, `Seldom`), `"gpu's"`(소문자 및 복수형 아포스트로피 오용, `GPUs`), 구 OS 명칭 `"OSX"`(현 macOS)가 사용되었습니다.

## 컨텍스트 상태 격리와 2가지 예외

OpenGL 컨텍스트 상태 격리는 성능과 기능을 크게 해치지 않는 범위에서 최대한 엄격하게 이루어지며, 다음 **두 가지 예외**를 제외하면 모든 OpenGL 컨텍스트 상태가 분리됩니다.

1. **프레임버퍼 바인딩 동기화**: 프레임버퍼 바인딩(있는 경우)은 항상 PTB와 동기화되며, `'EndOpenGL'` 또는 다른 `Screen` 명령을 호출할 때 `0`으로 초기화됩니다. 이는 외부 코드가 이미징 파이프라인 동작에 필요한 PTB 내부 프레임버퍼에 투명하게 렌더링할 수 있도록 하기 위함입니다.
2. **GPU 리소스 공유**: 원문 그대로 효율성을 위해 **텍스처**, 디스플레이 리스트(display lists), FBO, VBO, PBO, GLSL **셰이더** 같은 리소스(`Ressources` / `ressource sharing`)는 PTB와 사용자 코드 간에 공유됩니다.
   - **[역주]** 원문에 `"Ressources"`와 `"ressource"` 오타가 있습니다(표준 영어 철자는 `Resources` / `resource`).

원문은 초급·중급 OpenGL 사용자는 이러한 저수준 기능을 직접 건드리지 않을 것이고, 전문가라면 충돌을 쉽게 피할 수 있으므로 두 예외가 실무에서 문제가 되지 않는다고 설명합니다.

## 원문 미확인 사항

- `sharecontext`에 `0`, `1`, `2` 이외의 값을 전달했을 때의 동작 및 오류 처리: `미확인`
- `sharecontext=2`가 정상 지원하는 구체적인 OS 및 GPU 목록(`OSX` 미지원 외 세부 내역): `미확인`
- `Screen('BeginOpenGL')`을 이미 활성화한 상태에서 중복 호출하거나 `EndOpenGL` 없이 다른 창에 호출했을 때의 구체적 오류 동작: `미확인`

## 관련 함수

- `EndOpenGL`, `SetOpenGLTexture`, `GetOpenGLTexture`, `moglcore`
