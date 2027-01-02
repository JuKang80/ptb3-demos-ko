# MultiTouchPinchDemo — 두 손가락 핀치 감지 데모

> 📘 원문 번역본: [MultiTouchPinchDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/MultiTouchPinchDemo.md)

멀티터치 터치스크린이나 터치패드에서 "두 손가락 핀치(two-finger pinch)" 제스처를 감지하는 기본 데모입니다. 무작위 위치에 그려진 선분을 두 손가락 사이에 두고 가까이 좁히면 시행이 완료되며, 10회 시행을 마치거나 `Esc` 키를 누르면 종료합니다.

## 자주 쓰는 예시

```matlab
MultiTouchPinchDemo;           % 첫 터치스크린(또는 터치패드)·최대 화면으로 실행
MultiTouchPinchDemo([], 0, 0); % 0번 화면에서 기본 설정으로 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `dev` | 사용할 특정 터치 입력 장치 핸들 | 첫 터치스크린(없으면 첫 터치패드) 자동 선택 |
| `screenId` | 자극을 표시할 화면 번호(보통 터치스크린 표시면) | `max` (최대 screenId) |
| `debug` | Windows 환경 디버그 출력 활성화 플래그 | `0` |

## 주의할 점

- 현재 Linux + X11 디스플레이 시스템과 MS-Windows 10 이상에서만 동작하며, **Linux + Wayland에서는 동작하지 않습니다**.
- 터치패드 사용에는 별도의 시스템 구성이 필요할 수 있으므로 `help TouchInput`으로 설정 방법을 확인합니다.
- PTB 포럼의 선 교차 과제([discourse.group/t/help-with-multitouch/4953](https://psychtoolbox.discourse.group/t/help-with-multitouch/4953))에서 착안했으며, 파일 위치는 `Psychtoolbox/PsychDemos/MultiTouchPinchDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/MultiTouchPinchDemo](https://psychtoolbox.org/docs/MultiTouchPinchDemo) · 확인: 2026-12-26 · 관련: [MultiTouchDemo](MultiTouchDemo.md), [MultiTouchMinimalDemo](MultiTouchMinimalDemo.md), [TouchQueueCreate](../PsychBasic/TouchQueueCreate.md), [TouchEventGet](../PsychBasic/TouchEventGet.md)</sub>
