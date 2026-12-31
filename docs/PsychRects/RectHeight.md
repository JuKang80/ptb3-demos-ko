# RectHeight — 사각형의 세로 높이 반환

> 📘 원문 번역본: [RectHeight — 원문 충실 번역](../../docs-full-ko/PsychRects/RectHeight.md)

사각형 `[left, top, right, bottom]`의 세로 높이(`bottom - top`)를 반환합니다.

## 자주 쓰는 예시

```matlab
screenHeight = RectHeight(windowRect);
stimHeight = RectHeight([100, 50, 300, 250]);        % 200 반환
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `rect` | 높이를 구할 사각형 `[left, top, right, bottom]` | 필수 |

## 주의할 점

- 너비와 높이를 한 번에 얻으려면 `RectSize`를 사용합니다.
- MATLAB 이미지 배열 생성용 `[rows, columns]` 크기 벡터가 필요하면 `SizeOfRect`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/RectHeight](https://psychtoolbox.org/docs/RectHeight) · 확인: 2026-12-26 · 관련: [RectWidth](RectWidth.md), [RectSize](RectSize.md), [SizeOfRect](SizeOfRect.md), [RectTop](RectTop.md), [RectBottom](RectBottom.md)</sub>
