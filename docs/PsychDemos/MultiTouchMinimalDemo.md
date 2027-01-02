# MultiTouchMinimalDemo — 멀티터치 터치스크린 기본 데모

> 📘 원문 번역본: [MultiTouchMinimalDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/MultiTouchMinimalDemo.md)

멀티터치 터치스크린이나 터치패드의 기본 터치 입력을 받아 화면에 색상 도형으로 실시간 표시하는 최소 구성 데모입니다. 접촉 모양·압력 시각화 없이 핵심 터치 추적 흐름만 보여 주며, `Esc` 키를 누르면 종료합니다.

## 자주 쓰는 예시

```matlab
MultiTouchMinimalDemo;           % 기본 터치스크린(또는 터치패드)·최대 화면으로 실행
MultiTouchMinimalDemo([], 0, 1); % 0번 화면에서 고유 터치 ID와 갱신 간격(ms) 함께 출력
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `dev` | 사용할 특정 터치 입력 장치 핸들 | 첫 터치스크린(없으면 첫 터치패드) 자동 선택 |
| `screenId` | 자극을 표시할 화면 번호(보통 터치스크린 표시면) | `max` (최대 screenId) |
| `verbose` | `1`이면 각 터치 지점의 고유 터치 ID와 갱신 간 시간 차이(밀리초)를 함께 출력 | `0` |

## 주의할 점

- 현재 Linux + X11 디스플레이 시스템과 MS-Windows 10 이상에서만 동작하며, **Linux + Wayland에서는 동작하지 않습니다**. 터치패드 사용에는 별도의 시스템 구성이 필요할 수 있으므로 `help TouchInput`을 확인합니다.
- `verbose=1`로 설정하면 `DrawText`가 다른 그리기 함수 대부분보다 느려 전체 갱신 처리가 다소 느려집니다.
- 접촉 모양·방향·압력 시각화까지 필요한 경우 `MultiTouchDemo`를 참고합니다. 파일 위치는 `Psychtoolbox/PsychDemos/MultiTouchMinimalDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/MultiTouchMinimalDemo](https://psychtoolbox.org/docs/MultiTouchMinimalDemo) · 확인: 2026-12-26 · 관련: [MultiTouchDemo](MultiTouchDemo.md), [MultiTouchPinchDemo](MultiTouchPinchDemo.md), [TouchQueueCreate](../PsychBasic/TouchQueueCreate.md), [TouchEventGet](../PsychBasic/TouchEventGet.md)</sub>
