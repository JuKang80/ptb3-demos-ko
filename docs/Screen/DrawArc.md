# Screen('DrawArc') — 사각형에 내접하는 호 그리기

> 📘 원문 번역본: [Screen('DrawArc') — 원문 충실 번역](../../docs-full-ko/Screen/DrawArc.md)

지정한 사각형 영역 `rect` 안에 내접하는 호(arc)를 그립니다.

## 자주 쓰는 예시

```matlab
arcRect = [centerX - 100, centerY - 100, centerX + 100, centerY + 100];
Screen('DrawArc', window, [255 0 0], arcRect, 0, 90);  % 수직 기준 시계 방향으로 90도 호 그리기
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtr` | 호를 그릴 대상 창 핸들 | 생략 불가 |
| `color` | 픽셀에 채울 CLUT 인덱스 (스칼라 또는 `[r g b]` 벡터) | 검은색 (`black`) |
| `rect` | 호가 내접할 경계 사각형 영역 | 창 전체 |
| `startAngle` | 호의 시작 각도 (수직 방향 기준 시계 방향) | 생략 불가 |
| `arcAngle` | 호가 펼쳐지는 각도 크기 (수직 방향 기준 시계 방향) | 생략 불가 |

## 주의할 점

- `startAngle`과 `arcAngle`은 모두 수직 방향에서 시계 방향으로 측정합니다.
- `color`를 생략하면 해당 창 `pixelSize`의 표준 CLUT 기준 검은색으로 그려집니다.
- 선 두께를 지정하거나 내부를 채운 부채꼴을 그리려면 `Screen('FrameArc')` 또는 `Screen('FillArc')`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-DrawArc](https://psychtoolbox.org/docs/Screen-DrawArc) · 확인: 2026-12-24 · 관련: [FrameArc](FrameArc.md), [FillArc](FillArc.md)</sub>
