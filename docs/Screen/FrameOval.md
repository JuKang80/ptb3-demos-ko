# Screen('FrameOval') — 사각형에 내접하는 타원·원 테두리 그리기

> 📘 원문 번역본: [Screen('FrameOval') — 원문 충실 번역](../../docs-full-ko/Screen/FrameOval.md)

지정한 사각형 영역 `rect`에 내접하는 타원(정사각형이면 원)의 외곽선을 그립니다. `rect`를 `4행 × n열` 행렬로 넘기면 여러 타원 테두리를 한 번에 빠르게 그립니다.

## 자주 쓰는 예시

```matlab
ovalRect = [centerX - 60, centerY - 60, centerX + 60, centerY + 60];
Screen('FrameOval', window, [255 255 255], ovalRect, 2);      % 두께 2인 단일 원 테두리
Screen('FrameOval', window, ovalColors, ovalRects, 2);        % 다중 타원 테두리 일괄 그리기
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtr` | 타원 외곽선을 그릴 대상 창 핸들 | 생략 불가 |
| `color` | 스칼라, `[r g b]` 벡터, 또는 다중 타원용 `3행 × n열` / `4행 × n열` 색상 행렬 | 흰색 (`white`) |
| `rect` | 단일 경계 사각형 또는 다중 타원용 `4행 × n열` 행렬 (열마다 `[left; top; right; bottom]`) | 창 전체 |
| `penWidth` | 테두리 가로 선 두께 (다중 타원에서는 공통 스칼라 또는 타원별 벡터) | `1` |
| `penHeight` | 테두리 세로 선 두께 (단일 타원에서 `penWidth`와 같아야 하며 다중 타원에서는 무시됨) | `1` |
| `penMode` | 펜 모드 (완전히 무시됨) | 무시됨 |

## 주의할 점

- 단일 타원에서 `penWidth`와 `penHeight`에 서로 다른 값을 넘기면 둘 중 최댓값이 적용되며, 다중 타원 일괄 그리기에서는 `penHeight`와 `penMode`가 완전히 무시됩니다.
- 원이 아닌 타원(non-circular oval)에서는 테두리 선 두께가 균일하지 않게 그려지는 제한이 있습니다.
- 한 프레임에 여러 타원을 그릴 때는 루프 대신 `rect`(`4행 × n열`)와 `color`(`3행 × n열` 또는 `4행 × n열`) 행렬로 한 번에 전달하는 것이 빠르며, 내부를 채우려면 `Screen('FillOval')`을 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-FrameOval](https://psychtoolbox.org/docs/Screen-FrameOval) · 확인: 2026-12-23 · 관련: [FillOval](FillOval.md)</sub>
