# ShowCursor — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/ShowCursor
> 확인 날짜: 2026-12-31
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [ShowCursor — 마우스 커서 다시 표시 및 모양 변경](../../docs/PsychBasic/ShowCursor.md)

---

##### > Psychtoolbox > PsychBasic

```matlab
oldType = ShowCursor([type][, screenidOrWindow=0][, mouseid])
```

`ShowCursor`는 이전에 `HideCursor`를 호출해 숨겼던 마우스 포인터를 다시 표시합니다.

선택적 `'type'`을 지정하면 커서 모양도 함께 변경할 수 있습니다. 커서가 열려 있는 온스크린 창 위에 있지 않은 경우에는 커서가 다른 데스크톱 항목과 상호작용하는 동안 커서 표시 여부나 모양이 Psychtoolbox의 제어 아래 있지 않을 수 있으므로, 이 함수가 아무런 효과를 내지 못할 수 있다는 점에 유의합니다.

`'screenidOrWindow'`를 사용하면 이 함수를 적용할 화면이나 온스크린 창을 지정할 수 있습니다. 선택적 인자이지만, 여러 운영체제 간 크로스 플랫폼 호환성을 위해 이 매개변수를 제공하는 것을 강력히 권장합니다.

선택적 `'mouseid'`를 사용하면 다시 표시하거나 외형을 변경할 마우스 커서를 선택할 수 있습니다. 이 기능은 화면에 표시되는 마우스 커서가 여러 개일 때만 의미가 있으며, Linux/X11 전용 기능입니다.

반환값 `'oldType'`은 항상 `0`입니다. 이 조회 메커니즘은 PTB-3에서 지원되지 않으며 하위 호환성을 위해서만 반환됩니다.

### 이름으로 정의된 커서 모양 선택 (Cursor shape can be selected. These types are defined by name)

- `'Arrow'` = 표준 마우스 포인터 화살표입니다.
- `'CrossHair'` = 십자선(cross-hair) 커서입니다.
- `'Hand'` = 손 모양 기호입니다.
- `'SandClock'` = 모래시계 모양 커서입니다 (OSX에서는 사용할 수 없습니다).
- `'TextCursor'` = 텍스트 선택/캐럿 배치 커서입니다 (일명 I-빔, I Beam).

이러한 이름 외에도 `'type'`에 정수를 전달하여 추가적인 모양을 선택할 수 있습니다. 숫자와 모양의 매핑은 운영체제에 따라 다르므로 플랫폼 간 이식성이 없습니다. MS-Windows에서는 `0`부터 `13`까지의 숫자를 선택할 수 있습니다. Linux/X11에서는 설정에 따라 `0`부터 (최소) `152`까지, 혹은 그 이상의 넓은 범위에서 숫자를 선택할 수 있습니다. 숫자와 모양의 매핑은 C 헤더 파일 `"X11/cursorfont.h"`를 참고합니다. 잘못된 숫자를 전달하면 오류가 발생할 수 있습니다. Wayland 백엔드를 사용하는 Linux에서는 `'type'`으로 추가 사용자 정의 이름 문자열을 전달할 수 있습니다.

### LINUX

X-Server 버전이 1.7 이상이거나 최신 Wayland 서버에서 Wayland 디스플레이 백엔드를 사용하는 경우, Linux는 여러 개의 마우스 커서를 표시하고 처리할 수 있습니다.

### OSX

선택적 숫자 `'type'` 인자를 전달하면 커서 모양이 다음과 같이 변경됩니다.

- `0`: 화살표(Arrow) = `'Arrow'`와 동일
- `4`: I-빔(I Beam) = `'TextCursor'`와 동일
- `5`: 십자(Cross) = `'CrossHair'`와 동일
- `10`: 손(Hand) = `'Hand'`와 동일

크로스 플랫폼 이식성을 위해 가급적 이름 문자열을 사용하는 것이 좋습니다.

### Windows

선택적 숫자 `'type'` 인자를 전달하면 커서 모양이 다음과 같이 변경됩니다.

- `0`: 화살표 (`IDC_ARROW`)
- `1`: 십자선 (`IDC_CROSS`)
- `2`: 손 (`IDC_HAND`)
- `3`: 동서남북 네 방향 화살표 (`IDC_SIZEALL`)
- `4`: 남북 양방향 화살표 (`IDC_SIZENS`)
- `5`: 동서 양방향 화살표 (`IDC_SIZEWE`)
- `6`: 모래시계 (`IDC_WAIT`)
- `7`: 금지 원 기호 (`IDC_NO`)
- `8`: I-빔 (`IDC_IBEAM`)
- `9`: 북동-남서 양방향 화살표 (`IDC_SIZENESW`)
- `10`: 북서-남동 양방향 화살표 (`IDC_SIZENWSE`)
- `11`: 표준 화살표와 작은 모래시계 (`IDC_APPSTARTING`)
- `12`: 화살표와 물음표 (`IDC_HELP`)
- `13`: 수직 화살표 (`IDC_UPARROW`)

---

- 원문 파일 경로: `Psychtoolbox/PsychBasic/ShowCursor.m`
