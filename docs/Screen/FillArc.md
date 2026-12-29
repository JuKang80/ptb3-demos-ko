# Screen('FillArc') — 사각형에 내접하는 호 내부 채우기

> 📘 원문 번역본: [Screen('FillArc') — 원문 충실 번역](../../docs-full-ko/Screen/FillArc.md)

지정한 사각형 영역 `rect`에 내접하는 호(arc)의 내부를 `color`로 채워 그립니다.

## 자주 쓰는 예시

```matlab
arcRect = [centerX - 100, centerY - 100, centerX + 100, centerY + 100];
Screen('FillArc', window, [255 200 0], arcRect, 0, 120);  % 수직 기준 시계 방향으로 120도 채우기
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtr` | 채워진 호를 그릴 대상 창 핸들 | 생략 불가 |
| `color` | 픽셀에 채울 CLUT 인덱스 (스칼라 또는 `[r g b a]` 벡터) | 검은색 (`black`) |
| `rect` | 호가 내접할 경계 사각형 영역 | 창 전체 |
| `startAngle` | 호의 시작 각도 (수직선 기준 시계 방향) | 생략 불가 |
| `arcAngle` | 호가 펼쳐지는 각도 크기 (수직선 기준 시계 방향) | 생략 불가 |

## 주의할 점

- `startAngle`과 `arcAngle`은 모두 수직선 기준 시계 방향으로 측정합니다.
- `FillRect`·`FillOval`·`FillPoly`의 기본 색상이 흰색인 것과 달리 `FillArc`의 `color` 기본값은 검은색(`black`)입니다.
- 내부를 채우지 않고 호 외곽선만 그리려면 `Screen('DrawArc')` 또는 `Screen('FrameArc')`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-FillArc](https://psychtoolbox.org/docs/Screen-FillArc) · 확인: 2026-12-23 · 관련: [DrawArc](DrawArc.md), [FrameArc](FrameArc.md)</sub>
