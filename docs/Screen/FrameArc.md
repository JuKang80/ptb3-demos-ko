# Screen('FrameArc') — 사각형에 내접하는 호 외곽선 그리기

> 📘 원문 번역본: [Screen('FrameArc') — 원문 충실 번역](../../docs-full-ko/Screen/FrameArc.md)

지정한 사각형 영역 `rect`에 내접하는 호(arc)의 외곽선을 그립니다.

## 자주 쓰는 예시

```matlab
arcRect = [centerX - 100, centerY - 100, centerX + 100, centerY + 100];
Screen('FrameArc', window, [255 255 255], arcRect, 0, 120, 3, 3);  % 수직 기준 시계 방향 120도, 두께 3
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtr` | 호 외곽선을 그릴 대상 창 핸들 | 생략 불가 |
| `color` | 픽셀에 채울 CLUT 인덱스 (스칼라 또는 `[r g b]` 벡터) | 검은색 (`black`) |
| `rect` | 호가 내접할 경계 사각형 영역 | 창 전체 |
| `startAngle` | 호의 시작 각도 (수직선 기준 시계 방향) | 생략 불가 |
| `arcAngle` | 호가 펼쳐지는 각도 크기 (수직선 기준 시계 방향) | 생략 불가 |
| `penWidth` | 사용할 펜의 너비 (`penHeight`와 같아야 함) | 기본 펜 너비 |
| `penHeight` | 사용할 펜의 높이 (`penWidth`와 같아야 함) | 기본 펜 높이 |
| `penMode` | 펜 모드 (현재 무시됨) | 무시됨 |

## 주의할 점

- `startAngle`과 `arcAngle`은 모두 수직선 기준 시계 방향으로 측정하며, `color` 기본값은 흰색이 아니라 검은색(`black`)입니다.
- `penWidth`와 `penHeight`는 반드시 같은 값으로 지정해야 하며, `penMode` 인자는 현재 무시됩니다.
- 호의 내부를 채우려면 `Screen('FillArc')`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-FrameArc](https://psychtoolbox.org/docs/Screen-FrameArc) · 확인: 2026-12-23 · 관련: [DrawArc](DrawArc.md), [FillArc](FillArc.md)</sub>
