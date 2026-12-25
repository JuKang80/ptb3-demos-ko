# Screen('TextModes')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-TextModes
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 `Screen('TextModes')` 문서 전체 요약·재구성 (호출 시그니처, `Screen('TextMode')` 허용 모드 이름 문자열 셀 배열 반환 기능, OSX 기본 텍스트 렌더러 `1`(Apple `CoreText` 렌더러) 외 환경에서의 미지원 및 무효 처리 안내, 관련 함수). 단, `textModes`에 실제로 반환되는 모드 문자열 목록과 개수, 미지원 플랫폼·렌더러에서의 구체적 반환값, 최신 macOS·PTB 버전에서의 CoreText 렌더러 지원 유지 여부는 원문 미기재(`미확인`).

## 개요

`Screen('TextModes')`는 `Screen('TextMode')`에서 허용되는 텍스트 모드 이름들을 담은 문자열 셀 배열(`cell array of strings`)을 반환하는 `Screen` 하위 명령입니다.

```matlab
textModes = Screen('TextModes');
```

## 반환값

| 반환값 | 설명 |
|---|---|
| `textModes` | `Screen('TextMode')`에서 허용되는 텍스트 모드 이름들을 담은 문자열 셀 배열 (구체적 원소 목록은 `미확인`) |

## 플랫폼 제한 및 주의사항

- **지원 환경 제한**: 현재 Psychtoolbox에서는 기본 텍스트 렌더러 `1`(Apple `CoreText` 렌더러)을 사용하는 OSX 환경을 제외하고는 이 모드들 중 어느 것도 지원되지 않습니다.
- **미지원 환경 동작**: 지원되지 않는 환경에서는 `Screen('TextMode')`로 어떤 모드를 설정하더라도 경고 없이 조용히 무시(`silently ignored`)되며 아무런 효과가 없습니다.
- **[역주]** 원문에 다음과 같은 표기 특이점이 있습니다:
  1. 운영체제 명칭이 원문 작성 시점의 구 명칭 `"OSX"`(현 macOS)로 표기되어 있습니다.
  2. 문서 하단 `See also` 제목이 `###See also:`로 공백 없이 작성되어 공식 웹 페이지에서도 마크다운 제목으로 파싱되지 않고 문자열 그대로 표시됩니다.

## 원문 미확인 사항

- `textModes` 셀 배열에 실제로 포함되는 모드 문자열 목록과 항목 수: `미확인`
- 미지원 운영체제 또는 OSX의 비기본 텍스트 렌더러 환경에서 `Screen('TextModes')`를 호출했을 때의 반환값(전체 목록 반환 vs 빈 셀 배열 반환 여부): `미확인`
- 최신 Psychtoolbox 및 최신 macOS 환경에서 Apple `CoreText` 텍스트 렌더러(`1`)의 현재 지원 유지 여부: `미확인`

## 관련 함수

- `TextMode`
