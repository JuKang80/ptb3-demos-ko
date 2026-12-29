# Screen('FrameRect') — 사각형 테두리 그리기

> 📘 원문 번역본: [Screen('FrameRect') — 원문 충실 번역](../../docs-full-ko/Screen/FrameRect.md)

지정한 사각형 영역 `rect`의 외곽선을 `color`와 선 두께 `penWidth`로 그립니다. `rect`를 `4행 × n열` 행렬로 넘기면 여러 사각형 테두리를 한 번에 빠르게 그립니다.

## 자주 쓰는 예시

```matlab
targetRect = [centerX - 100, centerY - 60, centerX + 100, centerY + 60];
Screen('FrameRect', window, [255 255 255], targetRect, 3);    % 두께 3픽셀 단일 사각형 테두리
Screen('FrameRect', window, rectColors, targetRects, 2);      % 다중 사각형 테두리 일괄 그리기
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtr` | 사각형 테두리를 그릴 대상 창 핸들 | 생략 불가 |
| `color` | 스칼라, `[r g b]`/`[r g b a]` 벡터, 또는 다중 사각형용 `3행 × n열` / `4행 × n열` 색상 행렬 | 흰색 (`white`) |
| `rect` | 단일 사각형 좌표 또는 다중 사각형용 `4행 × n열` 행렬 (열마다 `[left; top; right; bottom]`) | 창 전체 |
| `penWidth` | 테두리 선 두께 (픽셀 단위, 단일 스칼라 또는 사각형별 두께 벡터) | `1` |

## 주의할 점

- 한 프레임에 여러 사각형 테두리를 그릴 때는 루프 대신 `rect`(`4행 × n열`)와 `color`(`3행 × n열` 또는 `4행 × n열`) 행렬로 한 번에 전달하는 것이 훨씬 빠릅니다.
- 다중 사각형 그리기에서 `penWidth`에 벡터를 넘기면 사각형마다 다른 테두리 두께를 지정할 수 있습니다.
- 테두리가 아니라 내부를 채우려면 `Screen('FillRect')`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-FrameRect](https://psychtoolbox.org/docs/Screen-FrameRect) · 확인: 2026-12-23 · 관련: [FillRect](FillRect.md)</sub>
