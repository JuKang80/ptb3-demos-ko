# psychassert

- **원문 URL**: https://psychtoolbox.org/docs/psychassert
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 `psychassert` 문서 전체 요약·재구성 (호출 시그니처, Matlab 7 내장 `assert()` 대체 목적, 내장 `assert` 유무에 따른 분기·에뮬레이션 동작, 2번째 인자 `MSG_ID` 미지원 제약과 지원 메시지 인자 형식, 공식 소스 경로). 단, 조건이 거짓일 때 에뮬레이션 오류 형식, `expression` 허용 자료형, `MSG_ID` 전달 시 구체적 동작, 최신 MATLAB·Octave 환경의 내장 판별 방식은 원문 미기재(`미확인`).

## 개요

`psychassert`는 Matlab 7 내장 함수 `assert()`를 대체하기 위해 제공되는 호환성 함수로, 구형 Matlab 설치 환경과 Octave 포트를 위해 마련되었습니다. (공식 경로: `Psychtoolbox/PsychBasic/psychassert.m`)

```matlab
psychassert(expression, ...)
```

## 인자

| 인자 | 구분 | 기본값 | 설명 |
|---|---|---|---|
| `expression` | 필수 | — | 참·거짓을 검증할 조건식 |
| `...` | 선택 | `미확인` | 조건 불만족 시 사용할 오류 메시지 문자열, 또는 메시지 서식 문자열과 가변 개수의 추가 인자 |

## 동작 요약

- **내장 `assert`가 지원되는 경우**: 설치된 Matlab 환경에서 `assert` 함수가 내장 함수로 지원되면, `psychassert`는 내장된 실제 `assert` 함수를 그대로 호출합니다. 상세한 사용법은 `help assert`를 참고하도록 안내합니다.
- **내장 `assert`가 없는 경우**: 환경에 `assert` 함수가 없으면 `psychassert`가 실제 `assert` 함수의 동작을 자체적으로 에뮬레이션(emulate)합니다.
- **알려진 제약 사항**: 자체 구현 `assert`가 Matlab의 `assert`와 비교해 갖는 유일한 알려진 제약은 **두 번째 인자로 `MSG_ID` 매개변수를 처리할 수 없다**는 점입니다. 단순 메시지 문자열만 전달하거나, 메시지 서식 문자열(formatting string)과 가변 개수의 인자를 함께 전달하는 형태는 동작해야 합니다.

- **[역주]** 원문에 다음과 같은 문법·표기 특이점이 있습니다:
  1. `"lacks a assert-function"`에서 모음으로 시작하는 단어 앞에 `an` 대신 `a`가 사용되었습니다(`an assert-function`이 맞음).
  2. `"Matlabs assert"`에서 소유격 아포스트로피(`'`)가 누락되었으며(`MATLAB's assert`가 맞음), 제품명도 `MATLAB` 대신 `Matlab`으로 표기했습니다.
  3. `"supported as builtin function"`에 관사 `a`가 빠져 있고(`as a builtin function`), `"wrt."`는 `"with respect to"`의 비공식 약어(`w.r.t.`)입니다.
  4. 시그니처 표기는 원문 웹 페이지의 말줄임표 문자(`…`)를 코드 블록에서는 MATLAB 문법에 맞춰 `...`으로 표기했습니다.

## 원문 미확인 사항

- `expression`이 거짓일 때 자체 에뮬레이션 구현이 발생시키는 정확한 오류 메시지 형식 및 오류 ID: `미확인`
- `expression`에 논리형 스칼라 외 숫자형이나 배열을 전달했을 때의 평가 규칙: `미확인`
- 내장 `assert`가 없는 환경에서 두 번째 인자로 `MSG_ID`를 전달했을 때 발생하는 구체적 동작(오류 발생 여부 또는 메시지로 오인 처리 여부): `미확인`
- 내장 `assert` 지원 여부 판별 방식 및 반환값 유무: `미확인`

## 관련 함수

- 별도 `See also` 섹션 없음 (MATLAB/Octave 호환 오류 처리 계열: `psychlasterror`, `psychrethrow`)
