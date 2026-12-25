# psychrethrow

- **원문 URL**: https://psychtoolbox.org/docs/psychrethrow
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 `psychrethrow` 문서 전체 요약·재구성 (호출 시그니처, Matlab 6.5 내장 `rethrow()` 대체 목적, 내장 `rethrow` 유무에 따른 분기·에뮬레이션 동작, 공식 소스 경로). 단, `msg` 인자의 허용 자료형(오류 구조체·`MException`·문자열), 에뮬레이션 구현의 구체적 오류 재발생 방식과 스택 추적 보존 여부는 원문 미기재(`미확인`).

## 개요

`psychrethrow`는 Matlab 6.5의 내장 함수 `rethrow()`를 대체하기 위해 제공되는 호환성 함수로, 구형 Matlab 설치 환경과 Octave 포트를 위해 마련되었습니다. (공식 경로: `Psychtoolbox/PsychBasic/psychrethrow.m`)

```matlab
psychrethrow(msg)
```

## 인자

| 인자 | 구분 | 기본값 | 설명 |
|---|---|---|---|
| `msg` | 필수 | — | 다시 발생시킬(rethrow) 오류 정보 (허용 자료형 등 세부 규격은 원문 본문 미기재, `미확인`) |

## 동작 요약

- **내장 `rethrow`가 지원되는 경우**: 설치된 Matlab 환경에서 `rethrow` 함수가 내장 함수로 지원되면, `psychrethrow`는 내장된 실제 `rethrow` 함수를 호출합니다.
- **내장 `rethrow`가 없는 경우**: 환경에 `rethrow` 함수가 없으면 `psychrethrow`가 실제 `rethrow` 함수의 동작을 자체적으로 에뮬레이션(emulate)합니다.

- **[역주]** 원문에 다음과 같은 문법·표기 특이점이 있습니다:
  1. `"Matlab 6.5s builtin rethrow()"`에서 소유격 아포스트로피(`'`)가 빠져 있으며(`MATLAB 6.5's`가 맞음), 제품명도 `MATLAB` 대신 `Matlab`으로 표기했습니다.
  2. `"supported as builtin function"`에서 부정관사 `a`가 누락되어 있습니다(`as a builtin function`이 자연스러움).

## 원문 미확인 사항

- `msg` 인자로 허용되는 자료형(예: `psychlasterror`가 반환한 오류 구조체, `MException` 객체, 또는 일반 오류 문자열 지원 여부): `미확인`
- 내장 `rethrow`가 없는 환경에서 에뮬레이션이 오류를 재발생시키는 구체적 방식(예: `error()` 사용 여부, 원본 스택 추적(stack trace) 및 오류 식별자 보존 여부): `미확인`
- 출력 반환값 유무 및 최신 MATLAB·GNU Octave 환경에서의 세부 동작: `미확인`

## 관련 함수

- 별도 `See also` 섹션 없음 (MATLAB/Octave 호환 오류 처리 계열: `psychlasterror`, `psychassert`)
