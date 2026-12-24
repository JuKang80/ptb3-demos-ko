# SetMouse — 마우스 커서 위치 옮기기

- 원문: https://psychtoolbox.org/docs/SetMouse
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
SetMouse(x, y [, windowPtrOrScreenNumber][, mouseid][, detachFromMouse=0])
```

화면에서 마우스 커서 위치를 정해요.

- 커서 위치 (x,y)는 화면 번호를 주면 그 화면 원점 기준, 온스크린 창을 주면 그 창이 표시되는 화면 원점 기준의 로컬 좌표예요. 안 주면 메인 화면(Screen 0) 원점 기준 전역 좌표예요.
- macOS에서 하위 호환 모드를 쓴다면 Retina 디스플레이를 제대로 처리하도록 온스크린 창 핸들을 지정하는 것이 좋아요.
- Linux Wayland에서는 2025년 기준으로 (x,y)가 항상 온스크린 창 기준 로컬 좌표예요. 다른 모든 시스템과 크게 다른 점이에요.

## mouseid와 detachFromMouse
- Linux X11에서는 `mouseid`로 여러 커서 중 옮길 커서를 고를 수 있어요. OS/X와 Windows에서는 조용히 무시돼요.
- macOS에서는 `detachFromMouse`를 기본값 0 대신 1로 두면 커서 움직임이 마우스 움직임에서 분리돼요. 커서가 그 자리에 고정되고 SetMouse()로만 옮길 수 있어요. Linux와 Windows에서는 현재 조용히 무시돼요.

## Linux Wayland 주의
- Wayland 백엔드에서는 일부 Wayland 기반 GUI에서만 지원되고 다른 GUI에서는 안 돼요. 지원하지 않는 시스템에서는 경고 메시지가 출력돼요.
- 지원하는 시스템에서도 SetMouse() 요청이 실제로 받아들여질지는 디스플레이 서버에 달렸어요. 일반적으로 온스크린 창에 포인터 포커스가 있을 때만 동작하고, 그때 (x,y)는 화면이 아니라 온스크린 창 기준 로컬 좌표예요. Wayland가 데스크톱 전역 좌표로 동작하기를 거부해서 피할 수 없다고 원문은 말해요.
- 어떤 Wayland GUI가 커서 위치 지정을 지원하는지는 https://wayland.app/protocols/pointer-warp-v1#wp_pointer_warp_v1 링크가 참고가 될 수 있어요.

[역주] 원문은 "Waylands refusal"로 소유격 표기가 빠져 있어요.

- SetMouse 호출 뒤 GetMouse가 새 커서 위치를 보고하기까지의 지연은 알 수 없어요. GetMouse가 즉시 새 위치를 보고하는 것처럼 보이지만 항상 그렇다는 보장은 없어요.

## 같이 보기
GetMouse, GetClicks
