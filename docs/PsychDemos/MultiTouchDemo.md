# MultiTouchDemo — 멀티터치 터치스크린 고급 데모

> 📘 원문 번역본: [MultiTouchDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/MultiTouchDemo.md)

멀티터치 터치스크린이나 터치패드에서 여러 터치 지점의 위치·타이밍뿐 아니라 접촉 모양(사각형 가로세로비), 접촉 방향, 압력(사각형 밝기)까지 추적·시각화하는 고급 데모입니다. 화면을 터치하면 색상 도형이 실시간으로 반응하며 `Esc` 키를 누르면 종료합니다.

## 자주 쓰는 예시

```matlab
MultiTouchDemo;           % 기본 터치스크린(또는 터치패드)·최대 화면으로 실행
MultiTouchDemo([], 0, 1); % 0번 화면에서 각 터치 지점의 모든 속성 텍스트 함께 표시
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `dev` | 사용할 특정 터치 입력 장치 핸들 | 첫 터치스크린(없으면 첫 터치패드) 자동 선택 |
| `screenId` | 자극을 표시할 화면 번호(보통 터치스크린 표시면) | `max` (최대 screenId) |
| `verbose` | `1`이면 각 터치 지점 가까이에 사용 가능한 모든 터치 속성 정보를 텍스트로 표시 | `0` |

## 주의할 점

- 현재 Linux + X11 디스플레이 시스템과 MS-Windows 10 이상에서만 동작하며, **Linux + Wayland에서는 동작하지 않습니다**. 터치패드 사용에는 별도의 시스템 구성이 필요할 수 있으므로 `help TouchInput`을 확인합니다.
- `verbose=1`로 설정하면 대량의 텍스트를 매 프레임 그리느라 처리 속도가 매우 느려져 터치 지점이 아주 천천히만 갱신됩니다.
- 장치가 지원하면 호버(hover) 거리 속성도 읽을 수 있으나 이 데모에서는 사용하지 않습니다. 기본 버전은 `MultiTouchMinimalDemo`를 참고하며, 파일 위치는 `Psychtoolbox/PsychDemos/MultiTouchDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/MultiTouchDemo](https://psychtoolbox.org/docs/MultiTouchDemo) · 확인: 2026-12-26 · 관련: [MultiTouchMinimalDemo](MultiTouchMinimalDemo.md), [MultiTouchPinchDemo](MultiTouchPinchDemo.md), [TouchQueueCreate](../PsychBasic/TouchQueueCreate.md), [TouchEventGet](../PsychBasic/TouchEventGet.md)</sub>
