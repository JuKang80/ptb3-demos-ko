# Screen('HideCursorHelper')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-HideCursorHelper
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 `Screen('HideCursorHelper')` 문서 전체 요약·재구성 (호출 시그니처, `HideCursor` 내부 보조 함수 용도와 직접 호출 금지 안내, 마우스 포인터 숨김 기능, 관련 함수). 단, `windowPntr`에 **온스크린 창** 핸들 외 스크린 번호 허용 여부, `mouseIndex`의 기본값·유효 범위·OS별 지원 여부, 반복 호출 시 중첩(참조 카운트) 동작 및 반환값 유무는 원문 미기재(`미확인`).

## 개요

`Screen('HideCursorHelper')`는 `HideCursor` 함수가 내부적으로 호출하는 보조(helper) `Screen` 하위 명령으로, 마우스 포인터를 숨깁니다. 공식 문서는 `Screen('HideCursorHelper')`를 직접 호출하지 말고 대신 `HideCursor`를 사용하도록 안내합니다.

```matlab
Screen('HideCursorHelper', windowPntr [, mouseIndex]);
```

## 인자

| 인자 | 기본값 | 설명 |
|---|---|---|
| `windowPntr` | (필수) | 대상 창(또는 화면) 지정 인자 (원문 본문에 상세 설명 미기재, `미확인`) |
| `mouseIndex` | `미확인` (선택) | 대상 마우스 장치 인덱스 (원문 본문에 상세 설명 미기재, `미확인`) |

- **[역주]** 원문에 다음과 같은 표기 특이점이 있습니다:
  1. 첫 번째 인자 이름이 다른 `Screen` 하위 명령의 일반 표기(`windowPtr`)와 달리 `windowPntr`로 표기되어 있습니다.
  2. 설명 문장 `"Hides the mouse pointer"` 끝에 마침표가 누락되어 있으며, 시그니처에 포함된 `windowPntr`와 `mouseIndex` 인자의 상세 설명이 본문에 없습니다.
  3. 문서 하단 `See also` 제목이 `###See also:`로 공백 없이 작성되어 공식 웹 페이지에서도 마크다운 제목으로 파싱되지 않고 문자열 그대로 표시됩니다.

## 원문 미확인 사항

- `windowPntr`에 **온스크린 창** 핸들 외에 스크린 번호도 전달할 수 있는지 여부: `미확인`
- `mouseIndex` 생략 시 기본값, 유효 인덱스 범위 및 OS별(예: Linux 전용 여부) 지원 차이: `미확인`
- `HideCursorHelper`를 연속 호출했을 때 내부 숨김 카운터(중첩 숨김)가 누적되는지 여부와 반환값 유무: `미확인`

## 관련 함수

- `ShowCursorHelper`
- `HideCursor` (본문에서 대신 호출하도록 권장하는 상위 함수)
