# Screen('GetMouseHelper') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-GetMouseHelper
> 확인 날짜: 2026-12-29
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('GetMouseHelper') — GetMouse 내부 마우스 상태 조회 보조 함수](../../docs/Screen/GetMouseHelper.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
[x, y, buttonValueArray, hasKbFocus, valuators, valuatorNames]= Screen('GetMouseHelper', numButtons [, screenNumber][, mouseIndex]);
```

이 함수는 `GetMouse`가 내부적으로 호출하는 보조 함수(helper function)입니다. `Screen('GetMouseHelper')`를 직접 호출하지 말고 대신 `GetMouse`를 사용하십시오.

`"numButtons"`는 `buttonValueArray`로 반환할 마우스 버튼의 개수입니다(`1 <= numButtons <= 32`). Linux와 Windows에서는 무시됩니다.

`"screenNumber"`는 여러 대의 마우스가 연결된 환경에서 마우스 상태를 조회할 PTB 화면 번호입니다. 이 값은 선택 사항이며(기본값 `0`), GNU/Linux에서만 적용됩니다. OS-X와 Windows에서는 의미가 없습니다.

단, 완전히 의미가 없는 것은 아닙니다. `screenNumber` 대신 온스크린 창 핸들을 전달하면, 네 번째 선택적 반환 인자인 `"hasKbFocus"`가 해당 온스크린 창에 키보드 입력 포커스가 있을 때 `1`, 없을 때 `0`을 반환합니다.

`"mouseIndex"`는 (마우스) 포인터 장치의 선택적 인덱스입니다. 기본값은 시스템 포인터이며, Linux에서만 적용됩니다.

`"valuators"`는 터치 입력 장치나 디지타이저 태블릿처럼 입력 장치가 두 개 이상의 축(`x` 및 `y` 위치 이외의 축)을 가지는 경우, 해당 축들의 값을 반환하는 `double` 값 벡터입니다. 반환되는 값의 예로는 펜 입력 장치나 터치스크린에서의 표면까지의 거리, 필압(pen pressure), 터치 면적, 또는 펜 방향 등이 있습니다.

Windows용 MATLAB에서는 현재 처음 두 개의 valuator가 Win32 API 함수 `GetPhysicalCursorPos()`가 보고하는 물리적 마우스 커서 위치 `PhysicalX`와 `PhysicalY`를 반환합니다.

OSX에서는 현재 처음 두 개의 valuator가 상대적 마우스 이동량 `deltaX`와 `deltaY`를 반환합니다.

### 관련 항목 (See also)

원문 기준 별도 관련 항목이 없습니다.
