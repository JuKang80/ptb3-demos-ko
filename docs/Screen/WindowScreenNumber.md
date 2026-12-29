# Screen('WindowScreenNumber') — 창이 표시되는 화면 번호 조회

> 📘 원문 번역본: [Screen('WindowScreenNumber') — 원문 충실 번역](../../docs-full-ko/Screen/WindowScreenNumber.md)

지정한 창 `windowPtr`가 표시되는 디스플레이의 화면 번호 `screenNumber`를 반환하며, 오프스크린 창이면 `-1`을 반환합니다.

## 자주 쓰는 예시

```matlab
screenNumber = Screen('WindowScreenNumber', window);               % 온스크린 창의 화면 번호 조회
offscreenScreen = Screen('WindowScreenNumber', offscreenWindow);   % 오프스크린 창이면 -1 반환
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtr` | 화면 번호를 조회할 대상 창 핸들 | 생략 불가 |

## 주의할 점

- 대상 `windowPtr`가 오프스크린 창이면 디스플레이 화면 번호 대신 `-1`을 반환하므로, 반환값을 화면 번호 전용 함수에 넘기기 전에 음수 여부를 확인합니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-WindowScreenNumber](https://psychtoolbox.org/docs/Screen-WindowScreenNumber) · 확인: 2026-12-24 · 관련: [Screens](Screens.md), [OpenWindow](OpenWindow.md), [WindowKind](WindowKind.md)</sub>
