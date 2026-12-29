# Screen('WindowSize') — 창 또는 화면의 픽셀 크기 조회

> 📘 원문 번역본: [Screen('WindowSize') — 원문 충실 번역](../../docs-full-ko/Screen/WindowSize.md)

지정한 창 핸들 또는 화면 번호의 너비 `width`와 높이 `height`를 픽셀(pixel) 단위로 반환합니다.

## 자주 쓰는 예시

```matlab
[width, height] = Screen('WindowSize', window);         % 그리기 가능한 영역 크기(픽셀) 조회
[screenWidth, screenHeight] = Screen('WindowSize', 0);  % 0번 화면의 픽셀 크기 조회
[fbWidth, fbHeight] = Screen('WindowSize', window, 1);  % 실제 프레임버퍼 크기 조회(내부 용도)
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPointerOrScreenNumber` | 크기를 조회할 창 핸들 또는 화면 번호 | 생략 불가 |
| `realFBSize` | `0`이면 사용자가 그릴 수 있는 영역 크기, `1`이면 창의 실제 프레임버퍼 크기 반환 | `0` (사용자 그리기 영역 크기) |

## 주의할 점

- 일부 스테레오 디스플레이 모드나 고색정밀도 모드에서는 내부 조정 때문에 사용자 그리기 영역 크기(`realFBSize = 0`)와 실제 프레임버퍼 크기(`realFBSize = 1`)가 다를 수 있습니다.
- `realFBSize = 1`은 주로 Psychtoolbox 내부 용도로 쓰이므로, 일반 자극 배치 계산에서는 기본값(`0`)을 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-WindowSize](https://psychtoolbox.org/docs/Screen-WindowSize) · 확인: 2026-12-23 · 관련: [Rect](Rect.md), [DisplaySize](DisplaySize.md), [GlobalRect](GlobalRect.md)</sub>
