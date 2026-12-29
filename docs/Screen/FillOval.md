# Screen('FillOval') — 사각형에 내접하는 타원·원 채우기

> 📘 원문 번역본: [Screen('FillOval') — 원문 충실 번역](../../docs-full-ko/Screen/FillOval.md)

지정한 사각형 영역 `rect`에 내접하는 타원(정사각형이면 원) 내부를 `color`로 채워 그립니다. `rect`를 `4행 × n열` 행렬로 넘기면 여러 타원을 한 번에 빠르게 그립니다.

## 자주 쓰는 예시

```matlab
ovalRect = [centerX - 60, centerY - 60, centerX + 60, centerY + 60];
Screen('FillOval', window, [255 255 255], ovalRect);             % 단일 원 채우기
Screen('FillOval', window, ovalColors, ovalRects, 120);          % 다중 타원 일괄 그리기 + 최대 지름 힌트
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtr` | 타원을 그릴 대상 창 핸들 | 생략 불가 |
| `color` | 스칼라, `[r g b]` 벡터, 또는 다중 타원용 `3행 × n열` / `4행 × n열` 색상 행렬 | 흰색 (`white`) |
| `rect` | 단일 경계 사각형 또는 다중 타원용 `4행 × n열` 행렬 (열마다 `[left; top; right; bottom]`) | 창 전체 |
| `perfectUpToMaxDiameter` | 깨짐 없이 완벽하게 그릴 최대 타원 지름 힌트 (픽셀) | 전체 디스플레이 크기 |

## 주의할 점

- 한 프레임에 여러 타원을 그려야 할 때는 루프 대신 `rect`(`4행 × n열`)와 `color`(`3행 × n열` 또는 `4행 × n열`) 행렬로 한 번에 넘기는 방식이 훨씬 빠릅니다.
- `perfectUpToMaxDiameter`의 기본값은 전체 디스플레이 크기라 속도 저하가 생길 수 있습니다. 그릴 타원의 최대 지름을 미리 알고 있다면 그 픽셀 값을 넘겨 그리기 속도를 높입니다.
- 내부를 채우지 않고 테두리만 그리려면 `Screen('FrameOval')`을 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-FillOval](https://psychtoolbox.org/docs/Screen-FillOval) · 확인: 2026-12-23 · 관련: [FrameOval](FrameOval.md)</sub>
