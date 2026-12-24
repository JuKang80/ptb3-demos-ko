# Screen('Version')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-Version
- **확인 날짜**: 2026-12-24
- **번역 범위**: 공식 `Screen('Version')` 문서 전체 요약·재구성 (`Screen` 버전 정보를 구조체로 반환하는 호출 문법 및 한 줄 설명). 단, 반환 구조체의 구체적 필드 구성·자료형, 선택 인자 지원 여부, `PsychtoolboxVersion`과의 차이 및 공식 `See also` 목록은 원문 미기재(`미확인`).

## 개요

`Screen('Version')`은 원문 그대로 `Screen`의 버전 정보를 MATLAB 구조체(`struct`)로 반환합니다(`"return the version of Screen in a struct"`).

```matlab
struct=Screen('Version')
```

- **[역주]** 원문에 다음과 같은 표기 특이점이 있습니다: (1) 본문 설명 `"return the version of Screen in a struct"`이 소문자로 시작하고 문장 끝 마침표(`.`)가 빠져 있습니다. (2) 시그니처 끝에 세미콜론(`;`)이 생략되어 있으며, 반환 변수명으로 MATLAB 내장 함수 이름인 `struct`를 그대로 사용했습니다. 실제 스크립트에서는 내장 함수 `struct()`가 가려지지(shadowing) 않도록 `verInfo = Screen('Version');`처럼 다른 변수명을 사용하는 것이 안전합니다.

## 인자 및 반환값

| 인자 / 반환값 | 기본값 | 설명 |
|---|---|---|
| 입력 인자 | 없음 | 원문 시그니처 기준 추가 입력 인자 없음 |
| `struct` | — | `Screen`의 버전 정보를 담은 구조체 반환값 |

## 원문 미확인 사항

- 반환되는 구조체에 포함된 구체적 필드 이름(예: 주/부 버전 번호, 빌드 날짜, 플랫폼 등)과 각 필드의 자료형: `미확인`
- 추가 입력 인자를 전달했을 때의 동작(무시 또는 오류 발생 여부): `미확인`
- `PsychtoolboxVersion` 함수가 반환하는 버전 정보와의 형식·범위 차이: `미확인`
- 공식 문서 `See also` 관련 함수 목록(원문 공란): `미확인`

## 관련 함수

- `미확인` (공식 원문 `See also` 항목 공란)
