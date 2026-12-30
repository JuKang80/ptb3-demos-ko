# AssertOpenGL — OpenGL 기반 Psychtoolbox-3 환경 확인

> 📘 원문 번역본: [AssertOpenGL — 원문 충실 번역](../../docs-full-ko/PsychBasic/AssertOpenGL.md)

현재 설치된 Psychtoolbox가 OpenGL 기반(PTB-3)이며 `Screen`이 정상 동작하는지 확인합니다. 조건을 만족하지 못하면 오류 메시지를 출력하고 실행을 중단합니다.

## 자주 쓰는 예시

```matlab
AssertOpenGL;                                   % 스크립트 시작 시 PTB-3(OpenGL) 환경 검증
screenNumber = max(Screen('Screens'));
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(입력 인자 없음)* | 추가 인자 없이 호출해 OpenGL 기반 PTB-3 환경 여부를 검증 | — |

## 주의할 점

- `Screen('Flip')`, `Screen('MakeTexture')`, `Screen('DrawTexture')` 등 OpenGL 기반 PTB-3 기능에 의존하는 실험 스크립트 최상단에서 호출해 구형 PTB-2 환경에서 실행되는 일을 방지합니다.
- 이미 PTB-3를 사용 중인데 오류가 나면 MATLAB/Octave 경로 설정 오류, 권한 부족(특히 Windows), 또는 시스템 C 런타임 라이브러리 불일치로 `Screen` MEX 파일을 로드하지 못했을 가능성이 큽니다.
- 오류 원인을 진단하려면 명령 창에서 `Screen`을 직접 실행해 보고, 파일 누락·접근 거부·유효하지 않은 MEX 파일 오류가 나오면 `SetupPsychtoolbox`를 다시 실행합니다.

---
<sub>출처: [psychtoolbox.org/docs/AssertOpenGL](https://psychtoolbox.org/docs/AssertOpenGL) · 확인: 2026-12-25 · 관련: [IsOSX](../PsychOneliners/IsOSX.md), [IsWin](../PsychOneliners/IsWin.md), [IsLinux](../PsychOneliners/IsLinux.md)</sub>
