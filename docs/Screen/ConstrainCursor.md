# Screen('ConstrainCursor')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-ConstrainCursor
- **확인 날짜**: 2026-12-25
- **번역 범위**: 공식 `Screen('ConstrainCursor')` 문서 전체 요약·재구성 (호출 시그니처, `addConstraint` `1`/`0` 제약 추가·해제, MS-Windows와 Linux/X11의 다중 영역 및 경계선 지원 차이, 향후 Linux/Wayland 이식성 주의, 창 닫기·종료·`ALT+TAB` 시 자동 해제, macOS 미지원 및 우회 안내). 단, `rect` 좌표 배열 형식, macOS 호출 시 동작, 1024개 한도 초과 및 타 창 전역 제약 해제 시 동작은 원문 미기재(`미확인`).

## 개요

`Screen('ConstrainCursor')`는 지정한 **온스크린 창**(`windowIndex`) 내부의 특정 영역으로 마우스 커서 위치를 제한(가두기)하거나 설정된 제약을 해제하는 하위 명령입니다.

```matlab
Screen('ConstrainCursor', windowIndex, addConstraint [, rect]);
```

## 제약 추가 (`addConstraint = 1`)

- **`rect` 지정 시**: 창 로컬 좌표계(window local coordinates)로 지정한 사각형 `rect` 내부로 마우스 커서를 제한합니다.
- **`rect` 생략 시**: 해당 **온스크린 창** 영역 전체로 커서를 제한해 커서가 창 밖으로 나가지 못하게 합니다.

### 플랫폼별 제약 영역 지원 차이

| 플랫폼 | 최대 제약 영역 수 | 특이 사항 |
|---|---|---|
| **MS-Windows** | **온스크린 창** 개수와 무관하게 전역 **단일 1개** 사각형 영역만 정의 가능 | 여러 창·다중 영역 불가 |
| **Linux / X11** | 현재 총 최대 **1024개** 제약 영역 정의 가능 | 여러 창에 걸치거나 한 창에 여러 영역 지정 가능. 빈 `rect`로 수평/수직 경계선 정의 지원 |
| **Apple macOS** | **미지원** | macOS 운영체제 한계로 현재 지원 불가 |

- **Linux/X11 전용 수평·수직 경계선(미로 구현 등)**: Linux/X11에서는 수평선이나 수직선을 정의하는 빈(empty) `rect`를 지정해 마우스 커서가 넘을 수 없는 경계선을 추가할 수 있습니다(예: 커서가 탐색하는 복잡한 미로 구성).
  - **향후 이식성 경고**: 이 기능은 **Wayland** 디스플레이 서버를 사용하는 향후 Linux용 Psychtoolbox에서는 지원되지 않습니다. Wayland 구현도 다중 영역 지정 자체는 제공하겠지만 원문 그대로 의미 체계가 크게 달라질 가능성이 높으므로(`"its semantic will very likely be different"`), 이 Linux/X11 전용 기능을 사용하면 MS-Windows뿐 아니라 향후 Wayland 기반 Linux에서도 이식성이 깨집니다.
- **[역주]** 원문에 다음과 같은 표기·문법 특이점이 있습니다:
  1. `"ie."`는 표준 약어 `i.e.,`에서 마침표·쉼표가 누락되었습니다.
  2. `"can not"`은 표준 띄어쓰기상 `cannot`이 일반적입니다.
  3. `"its semantic will very likely be different"`에서 의미 체계를 뜻할 때는 복수형 `semantics`가 자연스럽습니다.

## 제약 해제 (`addConstraint = 0`) 및 자동 해제

### 수동 해제 (`addConstraint = 0`)

- **Linux/X11**: `rect`를 지정하면 해당 **온스크린 창**의 지정된 `rect` 제약 영역만 제거하고, `rect`를 생략하면 해당 **온스크린 창**의 모든 제약 영역을 제거합니다.
- **MS-Windows**: 전역 제약 영역이 하나뿐이므로, 해당 **온스크린 창**에 전역 제약이 설정되어 있었다면 원문 그대로 `rect` 지정 여부와 관계없이(`"regardless if you specify 'rect' or not"`) 그 단일 전역 제약 영역을 제거합니다.

### 자동 해제 조건

- 활성 커서 제약이 걸린 **온스크린 창**을 닫으면 연관된 모든 커서 제약 영역이 자동으로 제거됩니다. 이는 `Screen('Close', windowIndex)`, 원문 그대로 `Screen('Closeall')`, `sca`를 통한 정상 종료뿐 아니라 적절한 오류 처리 하의 제어된 오류 중단(controlled error abort) 시에도 동일하게 적용됩니다.
- **Linux**: Octave/MATLAB을 종료(quit), 강제 종료(kill), 또는 크래시(crash)하더라도 포인터 제한이 해제됩니다.
- **MS-Windows**: `ALT+TAB`을 누르면 제한이 해제됩니다.
- **[역주]** 원문에 다음과 같은 표기·어법 특이점이 있습니다: (1) `"regardless if"`는 표준 구문 `"regardless of whether"`가 맞습니다. (2) `"Screen('Closeall')"`은 공식 하위 명령 표기 `Screen('CloseAll')`과 대소문자가 다릅니다.

## macOS 미지원 및 대안 안내

`Screen('ConstrainCursor')`는 macOS 운영체제의 한계 때문에 Apple macOS에서는 현재 지원되지 않으며 지원할 수도 없습니다. 일부 응용 사례에서는 `help SetMouse`의 `detachFromMouse` 매개변수 관련 설명을 참고해 macOS 한계를 우회할 수 있습니다.

## 원문 미확인 사항

- `rect` 인자의 정확한 좌표 형식(예: `[left top right bottom]` 및 수평·수직 빈 `rect` 판정 조건): `미확인`
- macOS에서 `Screen('ConstrainCursor')` 호출 시 오류 발생 여부 또는 무동작 반환 여부: `미확인`
- Linux/X11에서 1024개 한도 초과 시 동작 및 `addConstraint`에 `0`/`1` 외 값을 전달했을 때의 동작: `미확인`
- MS-Windows에서 다른 창에 의해 설정된 전역 제약을 다른 `windowIndex`로 해제 요청했을 때의 동작: `미확인`

## 관련 함수

- `HideCursorHelper` (원문 `See also` 기준; 본문에서 `SetMouse`, `Screen('Close')`, `Screen('CloseAll')`, `sca` 언급)
