# Screen('ShowCursorHelper')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-ShowCursorHelper
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 `Screen('ShowCursorHelper')` 문서 전체 요약·재구성 (호출 시그니처, `ShowCursor` 내부 보조 함수 용도와 직접 호출 금지 안내, 마우스 포인터 표시, 선택 인자 `cursorshapeid`를 통한 커서 모양 지정, Linux 전용 `mouseIndex` 마스터 장치 커서 설정, 관련 함수). 단, `screenIndex`에 **온스크린 창** 핸들 허용 여부, `cursorshapeid`의 유효 값 목록·기본값·OS별 지원 범위, `mouseIndex` 기본값 및 비-Linux 환경에서의 동작, 반환값 유무는 원문 미기재(`미확인`).

## 개요

`Screen('ShowCursorHelper')`는 `ShowCursor` 함수가 내부적으로 호출하는 보조(helper) `Screen` 하위 명령으로, 숨겨진 마우스 포인터를 화면에 표시합니다. 공식 문서는 `Screen('ShowCursorHelper')`를 직접 호출하지 말고 대신 `ShowCursor`를 사용하도록 안내합니다.

```matlab
Screen('ShowCursorHelper', screenIndex [, cursorshapeid][, mouseIndex]);
```

## 인자

| 인자 | 기본값 | 설명 |
|---|---|---|
| `screenIndex` | (필수) | 커서를 표시할 대상 스크린 인덱스 (세부 허용 형식은 `미확인`) |
| `cursorshapeid` | `미확인` (선택) | 지정하면 마우스 포인터를 표시하면서 특정 커서 모양(cursor shape)을 함께 선택 |
| `mouseIndex` | `미확인` (선택) | 지정한 마스터 `mouseIndex` 장치에 대해 커서를 설정 (**Linux 전용**) |

- **[역주]** 원문에 다음과 같은 문법·표기 특이점이 있습니다:
  1. `"setup cursor for given master mouseIndex device (Linux only)"`에서 동사구로 쓰여야 할 `"set up"`이 명사형 `"setup"`으로 붙여 표기되었습니다.
  2. 문서 하단 `See also` 제목이 `###See also:`로 공백 없이 작성되어 공식 웹 페이지에서도 마크다운 제목으로 파싱되지 않고 문자열 그대로 표시됩니다.

## 원문 미확인 사항

- `screenIndex`에 스크린 번호 외에 **온스크린 창** 핸들도 전달할 수 있는지 여부: `미확인`
- `cursorshapeid`로 허용되는 구체적 값 목록(정수 코드 또는 문자열 여부), 기본값 및 OS별 지원 커서 모양 차이: `미확인`
- `mouseIndex` 생략 시 기본값 및 Linux 외 OS에서 `mouseIndex`를 전달했을 때의 동작(조용히 무시되는지 또는 오류를 내는지 여부): `미확인`
- 반환값 유무: `미확인`

## 관련 함수

- `HideCursorHelper`
- `ShowCursor` (본문에서 대신 호출하도록 권장하는 상위 함수)
