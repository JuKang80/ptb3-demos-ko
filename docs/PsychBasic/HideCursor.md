# HideCursor

- **원문 URL**: https://psychtoolbox.org/docs/HideCursor
- **확인 날짜**: 2026-12-25
- **번역 범위**: 공식 `HideCursor` 문서 전체 요약·재구성 (기본 호출 시그니처, `screenidOrWindow`·`mouseid` 인자, OS별 기본 적용 범위, **온스크린 창** 생성 이후 호출해야 하는 이유). 단, 중복 호출 시 내부 카운터 누적 여부, `mouseid` 기본값 및 Wayland 백엔드 지원 여부, 잘못된 인자 전달 시 동작은 원문 미기재(`미확인`).

## 개요

`HideCursor`는 지정한 화면 또는 **온스크린 창**(`screenidOrWindow`)과 연관된 마우스 커서를 화면에서 숨기는 함수입니다. (공식 경로: `Psychtoolbox/PsychBasic/HideCursor.m`)

```matlab
HideCursor([screenidOrWindow=0][, mouseid])
```

- 원문 그대로 `'screenidOrWindow'`는 함수를 적용할 화면이나 **온스크린 창**을 지정할 수 있게 합니다(`"'screenidOrWindow' allows to specify the screen or onscreen window to which the function should apply."`).
  - **[역주]** 원문에 목적어가 빠진 구문 `"allows to specify"`가 사용되었습니다(`allows you to specify` 또는 `allows specifying`이 자연스럽습니다).

## 인자 및 플랫폼별 기본 동작

| 인자 | 기본값 | 설명 |
|---|---|---|
| `screenidOrWindow` | `0` (선택) | 커서를 숨길 대상 화면 번호 또는 **온스크린 창** 핸들 |
| `mouseid` | `미확인` (선택) | Linux/X11 환경에서 여러 마우스 커서 중 숨길 커서를 지정 (다른 OS에서는 조용히 무시) |

- **기본 적용 범위**: `screenidOrWindow`를 생략하면 기본값으로 Linux/X11에서는 화면 `0`(screen zero)의 커서만 숨겨지고, Windows와 원문 표기 `"Mac OS/X"`에서는 **모든 화면**의 커서가 숨겨집니다.
- **크로스 플랫폼 권장사항**: `screenidOrWindow`는 선택 인자이지만, 운영체제 간 일관된 호환성을 확보하려면 반드시 명시적으로 전달하는 것이 강력히 권장됩니다.
  - **[역주]** 원문에 구 운영체제 표기인 `"Mac OS/X"`가 사용되었습니다(표준 구 표기는 `Mac OS X`, 현재 공식 명칭은 `macOS`입니다).

## 호출 시점 및 동작 조건 주의사항

- **커서 위치 조건**: 커서가 열려 있는 **온스크린 창** 위에 놓여 있지 않으면 `HideCursor`가 아무 효과도 내지 못할 수 있습니다. 원문 그대로 커서가 다른 애플리케이션 창(`"other applications windows"`)과 상호작용하는 동안에는 커서의 표시 여부나 모양이 Psychtoolbox의 제어 범위를 벗어날 수 있기 때문입니다.
  - **[역주]** 원문에 소유격 아포스트로피가 빠진 `"other applications windows"`가 표기되어 있습니다(`other applications' windows` 또는 `other application windows`가 맞습니다).
- **올바른 호출 순서**: 열려 있는 **온스크린 창**이 전혀 없는 상태에서 호출하면 아무 동작을 하지 않을 수 있습니다. 따라서 `HideCursor`는 반드시 `Screen('OpenWindow')` 또는 `PsychImaging('OpenWindow')`를 호출한 **이후**에 실행해야 하며, 창을 열기 전에 호출하면 안 됩니다.

## 원문 미확인 사항

- `HideCursor`를 연속으로 여러 번 호출했을 때 숨김 횟수가 누적되어 `ShowCursor`도 같은 횟수만큼 호출해야 하는지 여부: `미확인`
- Linux/X11에서 `mouseid`를 생략했을 때의 기본값 및 Linux/Wayland 백엔드에서의 `mouseid` 지원 여부: `미확인`
- 존재하지 않는 `screenidOrWindow`나 `mouseid`를 전달했을 때 오류 발생 여부: `미확인`

## 관련 함수

- `ShowCursor`, `SetMouse`
