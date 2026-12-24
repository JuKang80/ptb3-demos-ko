# Screen('TextMode')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-TextMode
- **확인 날짜**: 2026-12-24
- **번역 범위**: 공식 `Screen('TextMode')` 문서 전체 요약·재구성 (지정 창의 텍스트 모드 설정·조회, OSX 기본 텍스트 렌더러 `1`(Apple CoreText) 외 플랫폼에서의 무효 처리 및 이식성·향후 지원 중단 경고). 단, `textMode` 허용 값 목록과 기본값, 조회 시·미지원 환경에서의 실제 반환값, 각 모드의 구체적 렌더링 효과는 원문 미기재(`미확인`).

## 개요

`Screen('TextMode')`는 지정한 창(`windowPtr`)의 텍스트 모드(text mode)를 설정하거나 조회합니다.

```matlab
oldCopyMode=Screen('TextMode', windowPtr [,textMode]);
```

- **[역주]** 문법 시그니처에서 입력 인자명은 `textMode`인데 반환값 변수명은 과거 QuickDraw 명명 관례를 반영한 `oldCopyMode`로 되어 있어 이름이 일치하지 않습니다.

## 인자 및 반환값

| 인자 / 반환값 | 기본값 | 설명 |
|---|---|---|
| `windowPtr` | (필수) | 텍스트 모드를 설정하거나 조회할 대상 창 핸들 |
| `textMode` | `미확인` (선택, 생략 시 조회) | 새로 설정할 텍스트 모드 값 |
| `oldCopyMode` | — | 이전(또는 현재) 텍스트 모드 반환값 |

## 플랫폼 제한 및 사용 주의사항

- **지원 환경**: 원문 그대로 기본 텍스트 렌더러 `1`을 사용하는 OSX 이외의 시스템에서는 전혀 효과가 없습니다(`"currently hasn't any effect whatsoever on systems other than OSX with its default textrenderer 1"`).
- **미지원 시스템 동작**: 지원되지 않는 시스템에서는 이 함수로 설정한 값이 경고 없이 조용히 무시됩니다(`silently ignored`).
- **이식성 및 향후 호환성 경고**: 원문 그대로 이 함수를 사용하면 코드의 이식성이 떨어지며, 개발진이 OSX에서 Apple `CoreText` 렌더러를 제거하기로 결정할 경우 향후 호환성이 보장되지 않을 수 있습니다(`"possibly not future proof if we would decide to remove the Apple CoreText renderer from OSX"`).
  - **[역주]** 원문에 다음과 같은 표기·문법 특이점이 있습니다: (1) `"textrenderer 1"`이 띄어쓰기 없이 한 단어로 표기되었습니다(`text renderer 1`). (2) 조건절에 `"if we would decide"`가 사용되었는데 표준 영어 문법에서는 `"if we decide"` 또는 `"if we were to decide"`가 자연스럽습니다. (3) 운영체제 명칭이 원문 작성 시점의 구 명칭 `"OSX"`(현 macOS)로 표기되어 있습니다.

## 원문 미확인 사항

- `textMode`로 전달할 수 있는 유효한 값 목록(문자열/정수 상수 여부)과 초기 기본값: `미확인`
- `textMode` 생략 시 또는 미지원 운영체제·렌더러에서 호출했을 때 `oldCopyMode`의 구체적 반환값: `미확인`
- OSX의 Apple CoreText 텍스트 렌더러(`1`)에서 각 `textMode`가 텍스트 그리기에 미치는 시각적 동작 차이: `미확인`
- 최신 Psychtoolbox 및 최신 macOS 버전에서 Apple CoreText 렌더러의 현재 지원 유지 여부: `미확인`

## 관련 함수

- `TextModes`
