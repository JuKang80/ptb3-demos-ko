# Screen('SetMouseHelper')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-SetMouseHelper
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 `Screen('SetMouseHelper')` 문서 전체 요약·재구성 (호출 시그니처, `SetMouse` 내부 보조 함수 용도와 직접 호출 금지 안내, 마우스 포인터 이동 및 지원 시스템(현재 OSX)에서의 마우스 분리 기능). 단, `x`·`y` 좌표계 기준과 단위, `mouseIndex`의 기본값·유효 범위·OS별 지원 여부, `detachFromMouse`의 허용 값·기본값·재연결 방법 및 타 OS 동작, 반환값 유무는 원문 미기재(`미확인`).

## 개요

`Screen('SetMouseHelper')`는 `SetMouse` 함수가 내부적으로 호출하는 보조(helper) `Screen` 하위 명령입니다. 마우스 포인터를 이동시키며, 지원하는 시스템(원문 기준 현재 OSX)에서는 포인터를 마우스 입력으로부터 분리(detach)할 수도 있습니다. 공식 문서는 `Screen('SetMouseHelper')`를 직접 호출하지 말고 대신 `SetMouse`를 사용하도록 안내합니다.

```matlab
Screen('SetMouseHelper', windowPntrOrScreenNumber, x, y [, mouseIndex][, detachFromMouse]);
```

## 인자

| 인자 | 기본값 | 설명 |
|---|---|---|
| `windowPntrOrScreenNumber` | (필수) | 대상 창 핸들 또는 스크린 번호 (원문 본문에 세부 규칙 미기재, `미확인`) |
| `x`, `y` | (필수) | 마우스 포인터를 이동할 목표 위치 좌표 (좌표계 기준 및 단위는 `미확인`) |
| `mouseIndex` | `미확인` (선택) | 대상 마우스 장치 인덱스 (OS별 지원 여부는 `미확인`) |
| `detachFromMouse` | `미확인` (선택) | 지원 시스템(현재 OSX)에서 포인터를 마우스로부터 분리할지 제어하는 선택 인자 (허용 값과 기본값은 `미확인`) |

- **[역주]** 원문에 다음과 같은 표기 특이점이 있습니다:
  1. 첫 번째 인자 이름이 다른 `Screen` 함수에서 널리 쓰이는 `windowPtrOrScreenNumber` 대신 `windowPntrOrScreenNumber`로 표기되어 있습니다.
  2. 운영체제 명칭이 원문 작성 시점의 구 명칭 `"OSX"`(현 macOS)로 표기되어 있습니다.
  3. 문서 하단 `See also` 제목이 `###See also:`로 공백 없이 작성되어 공식 웹 페이지에서도 마크다운 제목으로 파싱되지 않으며, 관련 함수 목록도 비어 있습니다.

## 원문 미확인 사항

- `x`, `y`가 창 기준 로컬 좌표인지 스크린 기준 전역 좌표인지 여부와 좌표 단위: `미확인`
- `mouseIndex` 생략 시 기본값, 유효 범위 및 OS별(예: Linux 전용 여부) 지원 차이: `미확인`
- `detachFromMouse`에 전달하는 구체적 값(예: `0`/`1` 여부), 기본값, 분리 후 마우스와 다시 연결하는 방법 및 OSX 외 플랫폼에서 지정했을 때의 동작: `미확인`
- 반환값 유무: `미확인`

## 관련 함수

- `SetMouse` (본문에서 대신 호출하도록 권장하는 상위 함수; 원문 `See also` 항목은 비어 있음)
