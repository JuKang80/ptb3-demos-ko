# SetMouse — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/SetMouse
> 확인 날짜: 2026-12-31
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [SetMouse — 마우스 커서 위치 이동](../../docs/PsychBasic/SetMouse.md)

---

##### > Psychtoolbox > PsychBasic

```matlab
SetMouse(x, y [, windowPtrOrScreenNumber][, mouseid][, detachFromMouse=0])
```

화면에서 마우스 커서의 위치를 지정합니다.

커서 위치 `(x, y)`는 화면 번호가 주어지면 해당 화면의 원점 기준, 온스크린 창이 주어지면 그 창이 표시되는 화면의 원점 기준의 "로컬(local)" 좌표입니다. 그렇지 않으면 주 화면(Screen `0`)의 원점을 기준으로 하는 "전역(global)" 좌표입니다. macOS에서 하위 호환 모드(backwards compatibility mode)를 사용하는 경우 Retina 디스플레이를 올바르게 처리하려면 온스크린 창 핸들을 지정하는 것이 바람직합니다. 참고: 2025년 현재 Wayland를 사용하는 Linux에서는 `(x, y)`가 항상 온스크린 창에 대한 로컬 좌표이며, 이는 다른 모든 시스템과의 뚜렷한 차이점입니다.

X11을 사용하는 Linux에서는 선택적 `'mouseid'` 매개변수를 통해 여러 개의 커서가 있을 때 그중 어느 커서의 위치를 옮길지 선택할 수 있습니다. OS/X와 Windows에서는 이 매개변수가 조용히 무시됩니다.

macOS에서는 선택적 `'detachFromMouse'` 매개변수를 기본값 `0` 대신 `1`로 설정하면 마우스 커서의 움직임이 마우스 이동으로부터 분리됩니다. 그러면 커서가 제자리에 고정되어 `SetMouse()`로만 이동할 수 있고 마우스를 움직여서는 더 이상 이동하지 않습니다. Linux와 Windows에서는 현재 이 매개변수가 조용히 무시됩니다.

Wayland 백엔드를 사용하는 Linux에서는 일부 Wayland 기반 GUI에서만 이 함수가 지원되고 다른 GUI에서는 지원되지 않습니다. `SetMouse()`를 지원하지 않는 시스템에서는 경고 메시지가 출력됩니다. 지원하는 시스템에서도 `SetMouse()` 요청을 실제로 수락할지 무시할지는 디스플레이 서버가 결정하며, 일반적으로는 온스크린 창이 포인터 포커스(pointer focus)를 가지고 있는 동안에만 동작합니다. 또한 비-Wayland 시스템에서의 동작과 달리 제공된 `(x, y)` 위치는 화면 기준이 아니라 온스크린 창 기준의 로컬 좌표입니다. 이는 Wayland가 데스크톱 전역 좌표에서 어떤 작업도 허용하지 않기 때문에 안타깝지만 피할 수 없는 제약입니다.

어떤 Wayland GUI가 마우스 커서 위치 지정을 지원하는지에 대한 정보는 다음 링크를 참고할 수 있습니다: https://wayland.app/protocols/pointer-warp-v1#wp_pointer_warp_v1

`SetMouse` 호출 시점과 `GetMouse`가 새 마우스 커서 위치를 보고하는 시점 사이의 지연 시간은 알려져 있지 않습니다. `GetMouse`는 새 위치를 즉시 보고하는 것처럼 보이지만, 항상 그럴 것이라고 보장할 수는 없습니다.

---

### 관련 항목 (See also)

`GetMouse`, `GetClicks`

- 원문 파일 경로: `Psychtoolbox/PsychBasic/SetMouse.m`
