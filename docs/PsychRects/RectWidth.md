# RectWidth — 사각형의 가로 너비 반환

> 📘 원문 번역본: [RectWidth — 원문 충실 번역](../../docs-full-ko/PsychRects/RectWidth.md)

사각형 `[left, top, right, bottom]`의 가로 너비(`right - left`)를 반환합니다.

## 자주 쓰는 예시

```matlab
screenWidth = RectWidth(windowRect);
stimWidth = RectWidth([100, 50, 300, 250]);          % 200 반환
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `rect` | 너비를 구할 사각형 `[left, top, right, bottom]` | 필수 |

## 주의할 점

- 너비와 높이를 한 번에 얻으려면 `RectSize`를 사용합니다.
- MATLAB 이미지 배열 생성용 `[rows, columns]` 크기 벡터가 필요하면 `SizeOfRect`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/RectWidth](https://psychtoolbox.org/docs/RectWidth) · 확인: 2026-12-26 · 관련: [RectHeight](RectHeight.md), [RectSize](RectSize.md), [SizeOfRect](SizeOfRect.md), [RectLeft](RectLeft.md), [RectRight](RectRight.md)</sub>
