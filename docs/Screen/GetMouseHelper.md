# Screen('GetMouseHelper')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-GetMouseHelper
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 `Screen('GetMouseHelper')` 문서 전체 요약·재구성 (호출 시그니처, `GetMouse` 내부 보조 함수 용도와 직접 호출 금지 안내, `numButtons`·`screenNumber`·`mouseIndex` 인자 규격 및 OS별 반영 여부, **온스크린 창** 핸들 전달 시 `hasKbFocus` 동작, 다축 장치 및 OS별 `valuators` 반환 특성). 단, `x`·`y` 좌표계 기준과 자료형, `buttonValueArray` 원소 값 의미 및 Linux·Windows에서의 배열 길이, `valuatorNames` 자료형·내용, `hasKbFocus`의 OS별 지원 범위와 스크린 번호 전달 시 반환값, Windows GNU Octave 환경의 `valuators` 동작, `mouseIndex` 유효 범위는 원문 미기재(`미확인`).

## 개요

`Screen('GetMouseHelper')`는 `GetMouse` 함수가 내부적으로 호출하는 저수준 보조(helper) `Screen` 하위 명령입니다. 공식 문서는 `Screen('GetMouseHelper')`를 직접 호출하지 말고 대신 `GetMouse`를 사용하도록 안내합니다.

```matlab
[x, y, buttonValueArray, hasKbFocus, valuators, valuatorNames]= Screen('GetMouseHelper', numButtons [, screenNumber][, mouseIndex]);
```

## 인자 및 반환값

| 인자 / 반환값 | 기본값 | 설명 |
|---|---|---|
| `numButtons` | (필수) | `buttonValueArray`로 반환할 마우스 버튼 수 (`1 <= numButtons <= 32`). Linux와 Windows에서는 무시됨 |
| `screenNumber` | `0` (선택) | 다중 마우스 환경에서 마우스를 조회할 PTB 스크린 번호(GNU/Linux에서만 반영되며 OS-X·Windows에서는 의미 없음). 단, 스크린 번호 대신 **온스크린 창** 핸들을 전달하면 4번째 반환값으로 키보드 입력 포커스 여부를 조회할 수 있음 |
| `mouseIndex` | 시스템 포인터 (선택) | 조회할 `(mouse)pointer` 장치의 인덱스. Linux에서만 반영됨 |
| `x`, `y` (반환 1, 2) | — | 마우스 커서의 `x`, `y` 위치 (세부 좌표계 기준은 `미확인`) |
| `buttonValueArray` (반환 3) | — | 마우스 버튼 상태 배열 |
| `hasKbFocus` (반환 4) | — | `screenNumber` 자리에 **온스크린 창** 핸들을 전달했을 때 해당 **온스크린 창**이 키보드 입력 포커스를 갖고 있으면 `1`, 그렇지 않으면 `0`을 반환 (원문 본문에서는 `"hsKbFocus"`로 표기) |
| `valuators` (반환 5) | — | 추가 입력 축 값의 `double` 벡터 (세부 동작은 아래 절 참고) |
| `valuatorNames` (반환 6) | — | valuator 이름 정보 (구체적 자료형과 형식은 `미확인`) |

- **[역주]** 원문에 다음과 같은 오타 및 표기 특이점이 있습니다:
  1. 시그니처의 4번째 반환값은 `hasKbFocus`이지만, 본문 설명에서는 `"hsKbFocus"`로 `a`가 누락된 오타가 있습니다.
  2. `"(mouse)pointer"`에 괄호 뒤 공백이 빠져 있습니다.
  3. 운영체제 명칭이 `"GNU/Linux"`와 `"Linux"`, `"OS-X"`와 `"OSX"`(현 macOS)로 혼용되어 있습니다.

## `valuators` 반환 동작 및 OS별 차이

- **다축 입력 장치 일반**: 입력 장치가 `x`·`y` 위치 외에 2개를 초과하는 축을 갖는 경우(예: 터치 입력 장치, 디지타이저 태블릿), `valuators`는 해당 축들의 값을 담은 `double` 벡터를 반환합니다. 예를 들어 펜 입력 장치나 터치스크린에서는 표면까지의 거리(distance to surface), 펜 압력(pen pressure), 터치 면적(touch area), 펜 방향(pen orientation) 등의 값이 반환될 수 있습니다.
- **Windows + Matlab**: 현재 처음 두 valuator는 Win32 API 함수 `GetPhysicalCursorPos()`가 보고하는 물리적 마우스 커서 위치 `PhysicalX`, `PhysicalY`를 반환합니다.
- **OSX**: 현재 처음 두 valuator는 상대적 마우스 이동량(delta)인 `deltaX`, `deltaY`를 반환합니다.
- **[역주]** 원문에 다음과 같은 문법·표기 특이점이 있습니다:
  1. `"more than two axis"`와 `"the values of those axis"`에서 복수형 `axes` 대신 단수형 `axis`가 사용되었습니다.
  2. `"On Windows with Matlab"`에서 `MATLAB` 대신 `Matlab`으로, `"Win32 api"`에서 `API`가 소문자 `api`로 표기되었으며, 공식 웹 페이지에서는 `PhysicalX`, `PhysicalY`, `GetPhysicalCursorPos`가 위키 링크로 자동 변환되어 있으나 Psychtoolbox 함수가 아닌 Win32 개념/API 명칭입니다.
  3. 문서 하단 `See also` 제목이 `###See also:`로 공백 없이 작성되어 마크다운 제목으로 파싱되지 않으며, 관련 함수 목록도 비어 있습니다.

## 원문 미확인 사항

- `x`, `y`의 좌표계 기준(창 기준 로컬 좌표 vs 스크린 전역 좌표) 및 반환 자료형: `미확인`
- `buttonValueArray` 원소의 값 규약(예: `0`/`1`) 및 `numButtons`가 무시되는 Linux·Windows 환경에서 반환되는 배열 길이: `미확인`
- `valuatorNames`의 자료형(예: 문자열 셀 배열 여부)과 플랫폼별 구성 내용: `미확인`
- `screenNumber` 대신 **온스크린 창** 핸들을 전달한 경우의 `hasKbFocus` 반환이 OS-X·Windows·Linux 모든 OS에서 동일하게 동작하는지 여부, 그리고 일반 스크린 번호를 전달했을 때의 `hasKbFocus` 반환값: `미확인`
- Windows에서 MATLAB이 아닌 GNU Octave 사용 시 `valuators` 반환 동작: `미확인`
- `mouseIndex`의 유효 값 범위 및 장치 인덱스 조회 방법: `미확인`

## 관련 함수

- `GetMouse` (본문에서 대신 호출하도록 권장하는 상위 함수; 원문 `See also` 항목은 비어 있음)
