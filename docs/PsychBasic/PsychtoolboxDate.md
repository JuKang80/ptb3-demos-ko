# PsychtoolboxDate

- **원문 URL**: https://psychtoolbox.org/docs/PsychtoolboxDate
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 `PsychtoolboxDate` 문서 전체 요약·재구성 (릴리스 날짜 문자열 반환 기능, 예시 형식, `DATNUM` 인자 전달 안내, 공식 소스 경로). 단, 반환 문자열의 정확한 자료형·출력 인자명, 릴리스 날짜 문자열의 생성 출처 및 로케일별 형식 변동 여부, GNU Octave 호환성은 원문 미기재(`미확인`).

## 개요

`PsychtoolboxDate`는 현재 설치된 Psychtoolbox의 릴리스 날짜를 문자열로 반환하는 함수입니다(예: `'1 August 1998'`). 반환된 문자열은 `DATNUM`의 인자로 전달해 사용할 수 있습니다. (공식 경로: `Psychtoolbox/PsychBasic/PsychtoolboxDate.m`)

- **[역주]** 원문 `"You can supply this string as an argument to DATNUM."`의 `DATNUM`은 MATLAB의 날짜 일련번호 변환 함수 `datenum`(대문자 표기 `DATENUM`)에서 `E`가 빠진 오타입니다. 또한 예시 날짜 `'1 August 1998'`은 초기 Psychtoolbox 버전 시기의 예시입니다.

## 동작 요약

- Psychtoolbox의 릴리스 날짜를 `'1 August 1998'`과 같은 영문 날짜 문자열 형식으로 돌려줍니다.
- 반환된 날짜 문자열을 날짜 변환 함수(원문 표기 `DATNUM`, 실제 MATLAB 함수 `datenum`)에 그대로 넘겨 날짜 수치로 변환하는 용도로 활용할 수 있습니다.

## 원문 미확인 사항

- 명시적 호출 시그니처, 출력 인자명 및 반환 자료형(`char` 문자 벡터 vs `string` 스칼라): `미확인`
- 릴리스 날짜 문자열을 가져오는 내부 출처(`PsychtoolboxVersion`과의 연동 여부 포함) 및 릴리스·로케일에 따른 날짜 형식 변동 여부: `미확인`
- GNU Octave 환경에서의 동작 및 `datenum` 파싱 호환성: `미확인`

## 관련 함수

- 별도 `See also` 섹션 없음 (버전 정보 조회 계열: `PsychtoolboxVersion`)
