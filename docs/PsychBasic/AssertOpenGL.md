# AssertOpenGL

- **원문 URL**: https://psychtoolbox.org/docs/AssertOpenGL
- **확인 날짜**: 2026-12-25
- **번역 범위**: 공식 `AssertOpenGL` 문서 전체 요약·재구성 (함수 목적, 원문이 소개하는 Psychtoolbox 버전·그래픽 라이브러리 구분, OpenGL 기반 PTB 판별 기준 함수, PTB-3 환경에서 오류 발생 시 원인 진단 및 해결 절차). 단, 내부적인 `Screen` 검사 구현 방식과 최신 환경(Apple Silicon macOS, Vulkan 백엔드 등)에서의 동작 차이는 원문 미기재(`미확인`).

## 개요

`AssertOpenGL`은 현재 설치된 Psychtoolbox가 OpenGL 기반이 아니거나 `Screen()`이 정상적으로 동작하지 않을 때 실행을 중단하고 오류 메시지를 출력하는 함수입니다.

```matlab
AssertOpenGL
```

- 공식 Psychtoolbox 디렉터리 구조상 실제 소스 위치는 `Psychtoolbox/PsychOneliners/AssertOpenGL.m`(`>Psychtoolbox>PsychOneliners`)입니다.
- OpenGL 기반 Psychtoolbox(PTB-3)는 이전 Psychtoolbox(PTB-2)와 부분적으로 호환되지 않으므로, OpenGL 기반 기능에 의존하는 실험 스크립트는 시작 부분에서 `AssertOpenGL`을 호출해 비-OpenGL 환경에서 실행될 때 적절한 경고를 내도록 해야 합니다.

## Psychtoolbox 버전 및 그래픽 라이브러리 구분

원문은 그대로 지금까지 서로 다른 그래픽 라이브러리에 기반한 **4가지 버전**의 Psychtoolbox가 있다고 서술한 뒤(`"To date there are four versions of the Psychtoolbox, each based on a different graphics library:"`), 실제로는 다음 **5개 항목**을 나열합니다.

1. **OS9**: Psychtoolbox-2 — Apple QuickDraw 기반
2. **Win**: Psychtoolbox-2 — 원문 표기 `"Direct X"` 및 GDI 기반
3. **Win**: 이식된 OSX-Psychtoolbox용 OpenGL (Psychtoolbox-3)
4. **OSX**: Psychtoolbox-3용 OpenGL
5. **Linux**: Psychtoolbox-3용 OpenGL

- 원문 그대로 OpenGL 기반 Psychtoolbox는 다음 함수들을 사용할 수 있는지 여부로 구별됩니다(`"distinguised"`):
  - `Screen('Flip', ...);` (원문 `Screen(‘Flip‘,…);`)
  - `Screen('MakeTexture');`
  - `Screen('DrawTexture');`
- **[역주]** 원문에 다음과 같은 내용·표기 오류가 있습니다: (1) 앞 문장은 `"four versions"`(4가지 버전)라고 했으나 바로 아래 목록은 5개 항목을 나열합니다(Linux 항목 추가 시 숫자 문구가 갱신되지 않은 것으로 보이며, 뒤 3개는 모두 OpenGL 기반 PTB-3입니다). (2) `"distinguised"`는 `distinguished`의 오타입니다. (3) `Screen(‘Flip‘,…);`에서 닫는 작은따옴표 대신 여는 따옴표가 중복 사용되었고 쉼표 뒤 공백이 누락되었습니다. (4) `"Direct X"`의 표준 표기는 `DirectX`이며 `"OSX"`는 구 OS 명칭(현 macOS)입니다.

## Psychtoolbox-3 환경에서 오류가 발생할 때의 원인 및 대처

이미 Psychtoolbox-3을 사용 중인데 `AssertOpenGL` 오류가 발생한다면 MATLAB/Octave + 시스템 구성 또는 Psychtoolbox 설치에 문제가 있을 가능성이 가장 높습니다.

### 주요 원인
1. **경로 설정 오류**: MATLAB/Octave 경로가 잘못되어 올바른 `Screen` MEX 파일을 찾지 못하거나 접근할 수 없는 경우
2. **권한 문제**: 보안 접근 권한이 부족한 경우(특히 MS-Windows 시스템에서 흔함)
3. **시스템 라이브러리 누락·불일치**: 호환되지 않는 C 런타임 라이브러리 등 필수 시스템 라이브러리가 없거나 잘못되어 `Screen` MEX 파일을 로드·초기화할 수 없는 경우

### 진단 및 해결 절차
- **1차 진단**: MATLAB/Octave 명령 프롬프트에 `Screen`을 직접 입력해 실행 오류 여부를 확인합니다.
- **재구성 실행**: 원문 그대로 `"file not found"`, `"file could not by accesses"`, `"invalid MEX file"` 같은 오류가 발생하면 두 경우 모두(`"In both cases"`) `SetupPsychtoolbox` 명령을 다시 실행해 보라고 권장합니다. 이를 통해 Psychtoolbox를 재구성해 문제를 해결하거나 더 자세한 진단·오류 메시지를 얻을 수 있습니다.
- **추가 참고**: `http://www.psychtoolbox.org`의 Psychtoolbox Wiki 내 `"Download"` 및 `"Frequently asked questions"` 섹션의 문제 해결 팁도 함께 확인하도록 안내합니다(원문 `"Make also sure"`).
- **[역주]** 원문에 다음과 같은 오타·어색한 표현이 있습니다: (1) `"file could not by accesses"`는 `"file could not be accessed"`의 오타입니다. (2) 앞 문단에서는 경로 오류·권한 문제·시스템 라이브러리 누락 등 세 가지 원인을 열거했으나 `"In both cases"`(두 경우 모두)로 지칭했습니다. (3) `"Make also sure"`는 어순이 부자연스러워 `"Also make sure"`가 자연스럽습니다. (4) 안내 URL이 구 HTTP 주소(`http://www.psychtoolbox.org`)로 기재되어 있습니다.

## 원문 미확인 사항

- `AssertOpenGL`이 내부적으로 `Screen`의 정상 동작 및 OpenGL 기반 여부를 확인하는 구체적 검사 로직(파일 존재 검사, 버전/심볼 검사 등): `미확인`
- 최신 MATLAB/Octave 및 Apple Silicon macOS·Vulkan 백엔드 환경에서의 동작 세부 사항: `미확인`

## 관련 함수

- `IsOSX`, `IsWin`, `IsLinux`
