# Screen('glPoint') — 지정 위치에 단일 점 그리기

> 📘 원문 번역본: [Screen('glPoint') — 원문 충실 번역](../../docs-full-ko/Screen/glPoint.md)

지정한 창 `windowPtr`의 `(x, y)` 위치에 `color` 색상과 선택 지름 `size`를 갖는 점 하나를 그립니다.

## 자주 쓰는 예시

```matlab
dotColor = [255, 255, 255];
Screen('glPoint', window, dotColor, centerX, centerY);       % 기본 지름으로 단일 점 그리기
Screen('glPoint', window, dotColor, centerX, centerY, 10);   % 지름 10인 단일 점 그리기
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtr` | 점을 그릴 대상 창 핸들 | 생략 불가 |
| `color` | 점의 색상 | 생략 불가 |
| `x`, `y` | 점을 그릴 위치 좌표 | 생략 불가 |
| `size` | 점의 지름(diameter) | 기본 점 크기 사용 |

## 주의할 점

- 랜덤 도트 필드(random dot fields)처럼 많은 점을 그려야 할 때는 `Screen('glPoint')`를 반복 호출하지 말고 `Screen('DrawDots')`를 사용합니다.
- `size`는 반지름이 아니라 **지름(diameter)**입니다(반면 `Screen('gluDisk')`의 크기는 반지름으로 지정합니다).

---
<sub>출처: [psychtoolbox.org/docs/Screen-glPoint](https://psychtoolbox.org/docs/Screen-glPoint) · 확인: 2026-12-26 · 관련: [DrawDots](DrawDots.md), [FrameRect](FrameRect.md), [gluDisk](gluDisk.md)</sub>
