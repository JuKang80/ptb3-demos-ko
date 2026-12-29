# Screen('GetMouseHelper') — GetMouse 내부 마우스 상태 조회 보조 함수

> 📘 원문 번역본: [Screen('GetMouseHelper') — 원문 충실 번역](../../docs-full-ko/Screen/GetMouseHelper.md)

`GetMouse`가 내부적으로 호출하는 저수준 보조 명령으로, 커서 위치·버튼 상태·창 키보드 포커스·다축 장치(valuator) 값을 반환합니다. 일반 실험 스크립트에서는 직접 호출하지 않고 `GetMouse`를 사용합니다.

## 자주 쓰는 예시

```matlab
[mouseX, mouseY, mouseButtons] = GetMouse(window);                                 % 일반 실험 코드에서는 GetMouse 사용 권장
[mouseX, mouseY, mouseButtons, hasKbFocus] = Screen('GetMouseHelper', 3, window);  % 창 핸들 전달 시 키보드 포커스 조회
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `numButtons` | `buttonValueArray`로 반환할 마우스 버튼 수 (`1`~`32`, Linux·Windows에서는 무시) | 생략 불가 |
| `screenNumber` | 조회할 PTB 화면 번호(Linux 전용) 또는 키보드 포커스를 확인할 온스크린 창 핸들 | `0` |
| `mouseIndex` | 조회할 포인터 장치 인덱스 (Linux 전용) | 시스템 포인터 |

반환값은 `[x, y, buttonValueArray, hasKbFocus, valuators, valuatorNames]`이며, `screenNumber` 자리에 온스크린 창 핸들을 전달하면 해당 창이 키보드 입력 포커스를 가졌을 때 `hasKbFocus = 1`, 아니면 `0`을 반환합니다.

## 주의할 점

- 공식 문서는 이 함수를 직접 호출하지 말고 상위 함수인 `GetMouse`를 사용하도록 권장합니다.
- OS별 반영 범위가 다릅니다: `numButtons`는 Linux·Windows에서 무시되고, `screenNumber`와 `mouseIndex`는 Linux에서만 반영됩니다.
- `valuators`는 터치스크린·태블릿의 압력·면적·방향 등 2축 초과 장치 값을 반환하며, Windows(MATLAB)에서는 처음 두 값이 물리 커서 위치(`PhysicalX`, `PhysicalY`), macOS에서는 상대 이동량(`deltaX`, `deltaY`)으로 반환됩니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-GetMouseHelper](https://psychtoolbox.org/docs/Screen-GetMouseHelper) · 확인: 2026-12-26 · 관련: [GetMouse](../PsychBasic/GetMouse.md)</sub>
