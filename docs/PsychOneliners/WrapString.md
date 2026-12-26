# WrapString

- **원문 URL**: https://psychtoolbox.org/docs/WrapString
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 원문 기반 한국어 설명·요약 (호출 문법, 공백→개행 변환 기반 줄바꿈 규칙, 고정폭 vs 가변폭 글꼴 한계)

## 개요

`WrapString`은 문자열의 일부 공백을 줄바꿈 문자(`'\n'`)로 바꾸어, 단어를 중간에 끊지 않으면서 각 줄이 지정한 최대 글자 수(`maxLineLength`)를 넘지 않도록 자동 줄바꿈해 주는 함수입니다. (공식 소스 경로: `Psychtoolbox/PsychOneliners/WrapString.m`)

```matlab
wrappedString = WrapString(string, [maxLineLength])
```

## 매개변수 및 반환값

| 이름 | 구분 | 설명 |
|---|---|---|
| `string` | 입력 | 줄바꿈을 적용할 원본 문자열 |
| `maxLineLength` | 선택 입력 | 한 줄의 최대 글자 수(기본값: `74`) |
| `wrappedString` | 반환 | 일부 공백만 `'\n'`으로 치환되고 나머지 문자는 원본과 동일한 줄바꿈 문자열 |

## 동작 및 주의사항

- **단어 단위 유지**: 단어 하나가 `maxLineLength`보다 길더라도 단어를 중간에서 강제로 쪼개지 않습니다.
- **글자 수 기준 계산**: 픽셀 너비가 아니라 **글자 수(character count)** 기준으로 줄을 나누므로, 고정폭(monospaced) 글꼴에서는 오른쪽 여백이 비교적 고르게 맞춰지지만 가변폭(proportionally spaced) 글꼴에서는 줄 길이가 들쭉날쭉할 수 있습니다.
- 픽셀 너비 기준으로 정확하게 줄바꿈해야 하는 경우에는 `Screen('TextWidth')`나 `TextBounds`를 활용하는 방법이 더 일반적입니다.
- **[역주]** (1) 원문 본문에 `"this schemes is"`라는 문법 오타가 있습니다(`"this scheme is"`가 맞습니다). (2) 온스크린 창에 안내문을 그릴 때는 `DrawFormattedText`의 `wrapat` 인자나 `WrapString`과 함께 사용할 수 있습니다.

## 관련 함수

- `DrawFormattedText`, `TextBounds`, `Screen('DrawText')`
