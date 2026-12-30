# GetMouse — 마우스 위치와 버튼 상태 조회

> 📘 원문 번역본: [GetMouse — 원문 충실 번역](../../docs-full-ko/PsychBasic/GetMouse.md)

현재 커서의 `(x, y)` 좌표와 마우스 버튼의 눌림 상태를 반환합니다. 온스크린 창 핸들을 넘기면 창 원점 기준 로컬 좌표와 입력 포커스 여부도 함께 얻을 수 있습니다.

## 자주 쓰는 예시

```matlab
[mouseX, mouseY, buttons, hasFocus] = GetMouse(window);         % 창 기준 좌표·버튼·포커스 상태 조회
if any(buttons)
    clickedButtons = find(buttons);                             % 현재 눌려 있는 버튼 인덱스 확인
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtrOrScreenNumber` | 좌표 계산 기준이 되는 온스크린 창 핸들 또는 화면 번호 (온스크린 창이면 `focus` 반환 가능) | 메뉴바가 있는 메인 화면 원점 기준 전역 좌표 |
| `mouseDev` | 조회할 특정 마우스·포인터 장치 인덱스 (Linux 전용, 다른 OS에서는 무시) | 기본 마우스 장치 |

반환값 `[x, y, buttons, focus, valuators, valinfo]`에서 `buttons`는 버튼 수만큼의 `1×N` 벡터(눌림 `1`, 뗌 `0`), `focus`는 창 입력 포커스 여부(`1`이면 포커스 있음), `valuators`·`valinfo`는 다축 입력 장치의 축 값과 메타데이터 구조체 배열입니다.

## 주의할 점

- 클릭을 직접 감지할 때는 다음 눌림을 기다리기 전에 버튼이 떼어질 때까지 먼저 기다려야 합니다. 클릭 대기와 첫 클릭 위치·횟수가 필요하면 `GetClicks`를 사용합니다.
- `xy = GetMouse(...)`처럼 1×2 좌표 벡터로 받는 구형 호출 방식은 더 이상 지원하지 않습니다.
- **OS별 차이**: Linux만 다중 장치 구분과 펜 태블릿·터치패드 등의 `valuators`/`valinfo`를 완전 지원합니다(조이스틱·게임패드는 보통 `Gamepad` 함수 사용). macOS는 여러 마우스를 합쳐 보고하고 Windows는 항상 3버튼 단일 마우스로 가정하며, 두 OS의 `valuators` 첫 두 값(상대 이동량 또는 물리 커서 위치)은 신뢰도와 단위가 불명확해 주의가 필요합니다.

---
<sub>출처: [psychtoolbox.org/docs/GetMouse](https://psychtoolbox.org/docs/GetMouse) · 확인: 2026-12-22 · 관련: [GetClicks](GetClicks.md), [SetMouse](SetMouse.md), [GetMouseIndices](../PsychHardware/GetMouseIndices.md), [Gamepad](../PsychHardware/Gamepad.md)</sub>
