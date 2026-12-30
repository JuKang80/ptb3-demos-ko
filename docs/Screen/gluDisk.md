# Screen('gluDisk') — 지정 위치에 원형 점(디스크) 그리기

> 📘 원문 번역본: [Screen('gluDisk') — 원문 충실 번역](../../docs-full-ko/Screen/gluDisk.md)

지정한 창 `windowPtr`의 `(x, y)` 위치에 `color` 색상과 선택 반지름 `size`를 갖는 원형 점을 그립니다.

## 자주 쓰는 예시

```matlab
dotColor = [255, 255, 255];
Screen('gluDisk', window, dotColor, centerX, centerY);      % 기본 크기로 점 그리기
Screen('gluDisk', window, dotColor, centerX, centerY, 15);  % 반지름 15인 원형 점 그리기
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtr` | 점을 그릴 대상 창 핸들 | 생략 불가 |
| `color` | 점의 색상 | 생략 불가 |
| `x`, `y` | 점을 그릴 위치 좌표 | 생략 불가 |
| `size` | 점의 반지름(radius) | 기본 크기 사용 |

## 주의할 점

- `Screen('glPoint')`와 시그니처가 비슷하지만 `glPoint`의 `size`는 지름(diameter)이고 `gluDisk`의 `size`는 **반지름(radius)**이므로 혼동하지 않도록 주의합니다.
- 많은 점을 한 번에 그려야 하는 경우에는 `Screen('DrawDots')`나 `Screen('FillOval')` 사용을 고려합니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-gluDisk](https://psychtoolbox.org/docs/Screen-gluDisk) · 확인: 2026-12-26 · 관련: [FrameRect](FrameRect.md), [glPoint](glPoint.md), [DrawDots](DrawDots.md), [FillOval](FillOval.md)</sub>
