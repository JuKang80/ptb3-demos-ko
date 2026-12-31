# RectSize — 사각형의 너비와 높이를 함께 반환

> 📘 원문 번역본: [RectSize — 원문 충실 번역](../../docs-full-ko/PsychRects/RectSize.md)

사각형 `[left, top, right, bottom]`의 가로 너비(`width`)와 세로 높이(`height`)를 두 출력 인자로 한 번에 반환합니다.

## 자주 쓰는 예시

```matlab
[screenWidth, screenHeight] = RectSize(windowRect);
[stimWidth, stimHeight] = RectSize(stimRect);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `rect` | 크기를 구할 사각형 `[left, top, right, bottom]` | 필수 |

## 주의할 점

- 반환 순서가 `[width, height]`(가로 먼저, 세로 나중)이므로 MATLAB 배열 순서 `[rows, columns]`(세로 먼저, 가로 나중)를 반환하는 `SizeOfRect`와 혼동하지 않도록 주의합니다.
- 너비나 높이 중 하나만 필요하면 `RectWidth` 또는 `RectHeight`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/RectSize](https://psychtoolbox.org/docs/RectSize) · 확인: 2026-12-26 · 관련: [SizeOfRect](SizeOfRect.md), [RectWidth](RectWidth.md), [RectHeight](RectHeight.md), [RectCenter](RectCenter.md)</sub>
