# ShowCursor

- **원문 URL**: https://psychtoolbox.org/docs/ShowCursor
- **확인 날짜**: 2026-12-25
- **번역 범위**: 공식 `ShowCursor` 문서 전체 요약·재구성 (커서 재표시, 이름·정수 기반 커서 모양 변경, `oldType` 반환값, Linux·macOS·Windows별 숫자 매핑 및 다중 커서 지원 조건). 단, `type` 생략 시 커서 모양 유지 여부, `screenidOrWindow` 생략 시 OS별 기본 적용 범위, `mouseid` 기본값 및 비-Linux 무시 여부, Wayland 커스텀 커서 이름 목록은 원문 미기재(`미확인`).

## 개요

`ShowCursor`는 이전에 `HideCursor`로 숨긴 마우스 포인터를 다시 표시하는 함수입니다. 선택 인자 `type`을 전달하면 커서의 모양(shape)도 함께 변경할 수 있습니다. (공식 경로: `Psychtoolbox/PsychBasic/ShowCursor.m`)

```matlab
oldType = ShowCursor([type][, screenidOrWindow=0][, mouseid])
```

- **동작 조건 주의**: 커서 위치가 열려 있는 **온스크린 창** 위에 있지 않으면 이 함수가 아무 효과를 내지 못할 수 있습니다. 커서가 다른 데스크톱 항목과 상호작용하는 동안에는 커서 표시 여부나 모양이 Psychtoolbox의 제어 아래에 있지 않을 수 있기 때문입니다.
- 원문 그대로 선택 인자 `'type'`을 지정하면 커서 모양을 바꿀 수 있게 하고(`"allows to alter"`), `'screenidOrWindow'`로 적용 대상 화면이나 **온스크린 창**을 지정할 수 있습니다(`"allows to specify"`).
  - **[역주]** 원문에 목적어가 생략된 `"allows to alter"`, `"allows to specify"` 표현이 사용되었습니다(`allows you to ...` 또는 `allows -ing`이 자연스럽습니다).

## 인자 및 반환값

| 항목 | 구분 / 기본값 | 설명 |
|---|---|---|
| `type` | 입력 (선택, 기본값 `미확인`) | 커서 모양을 지정하는 문자열 이름 또는 OS 종속 정수 코드 |
| `screenidOrWindow` | 입력 (선택, 기본값 `0`) | 적용할 화면 번호 또는 **온스크린 창** 핸들. 크로스 플랫폼 호환성을 위해 명시적 전달 강력 권장 |
| `mouseid` | 입력 (선택, 기본값 `미확인`) | 다시 표시하거나 모양을 바꿀 마우스 커서 ID. 다중 마우스 커서 환경에서만 의미가 있으며 원문 상단에는 Linux/X11 전용 기능으로 안내됨 |
| `oldType` | 반환값 | **항상 `0` 반환**. PTB-3에서는 이전 커서 타입 조회를 지원하지 않으며 하위 호환성 유지만을 위해 반환 |

## 이름으로 지정하는 커서 모양 (`type`)

운영체제 간 이식성을 위해 다음 문자열 이름 사용을 권장합니다.

| `type` 문자열 | 설명 | 비고 |
|---|---|---|
| `'Arrow'` | 표준 마우스 포인터 화살표 | - |
| `'CrossHair'` | 십자선(cross-hair) 커서 | - |
| `'Hand'` | 손 모양 기호 | - |
| `'SandClock'` | 모래시계(sand clock / hour-glass) 모양 | OSX(macOS)에서는 사용 불가 |
| `'TextCursor'` | 텍스트 선택/캐럿 배치 커서(I-Beam) | - |

- 이름 외에 정수 코드를 `type`으로 전달해 더 많은 모양을 고를 수 있지만, 숫자-모양 매핑은 운영체제에 따라 다르므로 플랫폼 간 이식성이 없습니다.
- Linux에서 Wayland 백엔드를 사용할 때는 원문 그대로 추가 사용자 정의 `"namestrings"`를 `type`으로 전달할 수 있습니다.
  - **[역주]** 원문에 띄어쓰기가 빠진 `"namestrings"`(`name strings`) 표기가 있으며, 문서 본문의 안내 문장(`"Cursor shape can be selected..."`, `"If provided, an optional numeric 'type' argument changes the cursor shape to:"`)이 HTML 상에서 `<h3>` 제목 태그로 잘못 렌더링되어 있습니다.

## 운영체제별 세부 사항 및 숫자 코드 매핑

### Linux
- X-Server **1.7 이상**을 사용하거나 최신 Wayland 서버에서 Wayland 디스플레이 백엔드를 사용하는 경우 다중 마우스 커서 표시 및 제어를 지원합니다.
- Linux/X11에서는 환경에 따라 `0`부터 (최소) `152` 이상까지의 정수 코드를 사용할 수 있으며, 번호별 모양 매핑은 C 헤더 파일 `"X11/cursorfont.h"`를 참고합니다. 유효하지 않은 번호를 전달하면 오류가 발생할 수 있습니다.
  - **[역주]** 원문 상단에서는 `mouseid` 다중 커서 기능을 `"Linux/X11 only feature"`라고 서술했으나, 아래 `LINUX:` 섹션에서는 Wayland 백엔드에서도 다중 커서 처리를 지원한다고 안내해 두 설명이 다소 어긋납니다.

### macOS (원문 표기: `OSX`)
숫자 `type` 인자를 전달할 때 지원하는 매핑은 다음과 같으며, 크로스 플랫폼 이식성을 위해 문자열 이름 사용이 권장됩니다.

| 숫자 코드 | 모양 | 대응 이름 |
|---|---|---|
| `0` | Arrow | `'Arrow'` |
| `4` | I Beam | `'TextCursor'` |
| `5` | Cross | `'CrossHair'` |
| `10` | Hand | `'Hand'` |

- **[역주]** 원문에 구 운영체제 명칭인 `"OSX"`(현 macOS)가 사용되었습니다.

### Windows
`0`부터 `13`까지의 정수 코드를 지정할 수 있습니다.

| 숫자 코드 | 모양 | Win32 상수 |
|---|---|---|
| `0` | 표준 화살표(Arrow) | `IDC_ARROW` |
| `1` | 십자선(Crosshair) | `IDC_CROSS` |
| `2` | 손 모양(Hand) | `IDC_HAND` |
| `3` | 4방향 화살표(동서남북) | `IDC_SIZEALL` |
| `4` | 남북 양방향 화살표 | `IDC_SIZENS` |
| `5` | 동서 양방향 화살표 | `IDC_SIZEWE` |
| `6` | 모래시계(Hourglass) | `IDC_WAIT` |
| `7` | 사선 원 / 금지(Slashed circle) | `IDC_NO` |
| `8` | I-beam | `IDC_IBEAM` |
| `9` | 북동-남서 양방향 화살표 | `IDC_SIZENESW` |
| `10` | 북서-남동 양방향 화살표 | `IDC_SIZENWSE` |
| `11` | 표준 화살표 + 작은 모래시계 | `IDC_APPSTARTING` |
| `12` | 화살표 + 물음표 | `IDC_HELP` |
| `13` | 수직 위쪽 화살표 | `IDC_UPARROW` |

## 원문 미확인 사항

- `type`을 생략하거나 빈 값(`[]`)으로 호출했을 때 기존 커서 모양이 유지되는지 기본 화살표로 초기화되는지 여부: `미확인`
- `screenidOrWindow` 생략 시 OS별 기본 적용 범위(예: Linux 화면 `0` vs Windows/macOS 전체 화면): `미확인`
- `mouseid` 기본값 및 Windows/macOS에서 `mouseid` 전달 시 무시 여부: `미확인`
- macOS에서 `'SandClock'`을 지정하거나 `0, 4, 5, 10` 외의 정수 코드를 전달했을 때의 동작(오류 vs 무시): `미확인`
- Linux Wayland 백엔드에서 지원하는 추가 사용자 정의 커서 이름 문자열 목록: `미확인`

## 관련 함수

- 원문 하단에 별도 `See also` 섹션은 기재되어 있지 않습니다(`미확인`). (본문에서 `HideCursor` 언급)
