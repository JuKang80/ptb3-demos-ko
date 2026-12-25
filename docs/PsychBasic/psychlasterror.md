# psychlasterror

- **원문 URL**: https://psychtoolbox.org/docs/psychlasterror
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 `psychlasterror` 문서 전체 요약·재구성 (Matlab-7 `'lasterror'` 대체 목적, `'lasterror'` 지원 시 반환 동작 및 미지원 시 구형 `lasterr` 폴백 동작, 공식 소스 경로). 단, 호출 시그니처 및 입력 인자(`'reset'` 등) 지원 여부, 폴백 시 반환 자료형 차이(`struct` vs 문자열)와 구조체 필드 구성은 원문 미기재(`미확인`).

## 개요

`psychlasterror`는 Matlab-7의 `'lasterror'`를 대체하기 위해 제공되는 호환성 함수로, 구형 Matlab 설치 환경과 Octave 포트를 위해 마련되었습니다. (공식 경로: `Psychtoolbox/PsychBasic/psychlasterror.m`)

## 동작 요약

- **`'lasterror'`가 지원되는 경우**: 설치된 Matlab 환경에서 `'lasterror'` 변수, M-파일 또는 내장 함수가 지원되면 `psychlasterror`는 해당 `'lasterror'` 결과를 반환합니다.
- **지원되지 않는 경우**: 그 외의 환경에서는 대신 더 오래된 `lasterr` 변수를 반환합니다.

- **[역주]** 원문에 다음과 같은 표기·용어 특이점이 있습니다:
  1. `"Matlab-7"`처럼 하이픈을 포함해 표기했으며(같은 계열인 `psychassert` 문서의 `"Matlab 7"`과 표기가 불일치), 공식 제품명 `MATLAB` 대신 `Matlab`을 사용했습니다.
  2. 원문은 `'lasterror'`를 "변수, M-파일 또는 내장 함수(`variable, M-File or builtin function`)"로, `lasterr`를 "더 오래된 `lasterr` 변수(`older lasterr variable`)"로 서술하지만, 실제 MATLAB에서 `lasterror`와 `lasterr`는 변수가 아니라 최근 오류 정보를 조회·설정하는 함수입니다.

## 원문 미확인 사항

- 명시적 호출 시그니처(입력·출력 인자명) 및 `lasterror('reset')` 같은 입력 인자 전달 지원 여부: `미확인`
- `'lasterror'` 사용 시와 `lasterr`로 대체 반환 시의 반환값 자료형 차이(오류 구조체 vs 문자열) 및 포함 필드 목록: `미확인`
- 최신 MATLAB 및 GNU Octave 환경에서 `'lasterror'` 지원 여부 판별 방식과 세부 동작: `미확인`

## 관련 함수

- 별도 `See also` 섹션 없음 (MATLAB/Octave 호환 오류 처리 계열: `psychassert`, `psychrethrow`)
