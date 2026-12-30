# AssertOpenGL — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/AssertOpenGL
> 확인 날짜: 2026-12-30
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [AssertOpenGL — OpenGL 기반 Psychtoolbox-3 환경 확인](../../docs/PsychBasic/AssertOpenGL.md)

---

##### > Psychtoolbox > PsychOneliners

```matlab
AssertOpenGL
```

설치된 Psychtoolbox가 OpenGL 기반이 아니거나 `Screen()`이 정상적으로 동작하지 않으면 실행을 중단하고 오류 메시지를 출력합니다. 현재까지 Psychtoolbox에는 서로 다른 그래픽스 라이브러리에 기반한 네 가지 버전이 존재합니다:

- OS9: Apple의 QuickDraw 기반 Psychtoolbox-2
- Win: Direct X 및 GDI 기반 Psychtoolbox-2
- Win: 이식된 OSX-Psychtoolbox, 즉 Psychtoolbox-3용 OpenGL
- OSX: Psychtoolbox-3용 OpenGL
- Linux: Psychtoolbox-3용 OpenGL

OpenGL 기반 Psychtoolbox는 이전 Psychtoolbox 버전들과 부분적으로 호환되지 않습니다(아래 참고). OpenGL 기반 Psychtoolbox에 의존하는 스크립트는 사용자가 비-OpenGL 기반 Psychtoolbox가 설치된 컴퓨터에서 이를 실행하려 할 때 적절한 경고를 출력하도록 `AssertOpenGL`을 호출해야 합니다.

OpenGL 기반 Psychtoolbox는 다음 함수들의 사용 가능 여부로 구분됩니다:

```matlab
Screen('Flip', ...);
Screen('MakeTexture');
Screen('DrawTexture');
```

Psychtoolbox-3를 사용 중인 것이 확실한데도 이 오류 메시지가 나타난다면, 가장 가능성 높은 원인은 MATLAB/Octave 및 시스템 환경 설정 문제이거나 Psychtoolbox 설치 문제입니다.

일반적으로는 MATLAB/Octave 경로 설정이 잘못되어(올바른 `Screen` 파일이 경로에 없음) `Screen` MEX 파일을 찾거나 접근할 수 없거나, 권한 문제(보안 접근 권한 부족 — 주로 MS-Windows 시스템에서 발생) 때문이거나, 호환되지 않는 형식의 C 런타임 라이브러리처럼 시스템 라이브러리가 누락되었거나 잘못되어 `Screen` MEX 파일을 로드 및 초기화할 수 없는 경우입니다. 이 문제가 원인인지 확인하려면 프롬프트에 `"Screen"` 명령을 직접 입력해 보세요.

두 경우 모두 `"file not found"`, `"file could not be accessed"`, 또는 `"invalid MEX file"` 같은 오류 메시지로 나타나며, 이때 `SetupPsychtoolbox` 명령을 다시 실행해 보시기 바랍니다. 이렇게 하면 Psychtoolbox를 재구성하여 문제를 해결하거나, 더 자세한 진단 오류 및 문제 해결 메시지를 제공합니다. 또한 [Psychtoolbox Wiki](https://www.psychtoolbox.org)의 "Download" 및 "Frequently asked questions" 섹션에 있는 문제 해결 안내도 반드시 읽어 보세요.

---

### 관련 항목 (See also)

`IsOSX`, `IsWin`, `IsLinux`

- 원문 파일 경로: `Psychtoolbox/PsychOneliners/AssertOpenGL.m`
