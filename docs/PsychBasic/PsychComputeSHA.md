# PsychComputeSHA

- **원문 URL**: https://psychtoolbox.org/docs/PsychComputeSHA
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 `PsychComputeSHA` 문서 전체 요약·재구성 (호출 문법, 문자열 SHA 해시 계산 기능, GNU Octave 내장 `hash()` 및 Java `MessageDigest` 폴백 구현, 입력·출력 인자 및 지원 `shaId` 5종, 공식 소스 경로). 단, 반환 해시 문자열의 대소문자·인코딩 형식, 비문자열·멀티바이트 문자 처리 규칙 및 Java 미사용(`-nojvm`) 환경 동작은 원문 미기재(`미확인`).

## 개요

`PsychComputeSHA`는 주어진 문자열의 **SHA 해시(hash)** 값을 계산해 문자열로 반환하는 함수입니다. (공식 경로: `Psychtoolbox/PsychBasic/PsychComputeSHA.m`)

```matlab
hash = PsychComputeSHA(msg [, shaId='256'])
```

## 내부 구현 방식

- **GNU Octave**: 내장 `hash()` 함수가 존재하면 이를 직접 사용합니다.
- **MATLAB 또는 구버전 Octave**: 내장 `hash()` 함수가 없는 경우 Java의 `MessageDigest` 해싱 클래스로 폴백(fallback)하여 같은 해시를 계산합니다. 원문은 이 폴백 경로가 내장 `hash()`보다 약간 덜 효율적이라고 설명합니다.

## 입력 인자 및 반환값

| 구분 | 이름 | 필수 여부 | 기본값 | 설명 |
|---|---|---|---|---|
| 입력 | `msg` | 필수 | 없음 | SHA 해시를 계산할 대상 문자열 |
| 입력 | `shaId` | 선택 | `'256'` | 사용할 SHA 알고리즘을 지정하는 숫자 문자열. 생략하면 SHA-256(`'256'`)을 사용 |
| 출력 | `hash` | - | - | 계산된 SHA 해시 문자열 |

### 지원되는 `shaId` 목록

원문 기준으로 MATLAB과 GNU Octave 모두에서 지원하는 `shaId` 값은 다음 5가지입니다.

- `'1'` (SHA-1)
- `'224'` (SHA-224)
- `'256'` (SHA-256, 기본값)
- `'384'` (SHA-384)
- `'512'` (SHA-512)

- **[역주]** 원문 문장 `Currently the following shaId's are supported`에는 복수형 표기에 소유격 아포스트로피(`shaId's`)가 사용되었습니다. 또한 MATLAB에서 `-nojvm` 옵션 등으로 Java 런타임이 비활성화된 경우의 동작은 원문에 별도로 명시되어 있지 않습니다(`미확인`).

## 원문 미확인 사항

- 반환되는 `hash` 문자열의 세부 형식(16진수 소문자·대문자 구분, `char` 배열 여부 등): `미확인`
- 비-ASCII(UTF-8 멀티바이트) 문자열이나 `uint8` 바이트 배열 입력 시의 인코딩·처리 규칙: `미확인`
- Java가 비활성화된 MATLAB(`-nojvm`) 환경에서의 동작 및 지원하지 않는 `shaId` 전달 시 오류 처리 방식: `미확인`

## 관련 함수

- 별도 `See also` 섹션 없음
