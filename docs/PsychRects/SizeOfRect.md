# SizeOfRect — 사각형에 대응하는 MATLAB 이미지 배열 크기 반환

> 📘 원문 번역본: [SizeOfRect — 원문 충실 번역](../../docs-full-ko/PsychRects/SizeOfRect.md)

Psychtoolbox 사각형 `[left, top, right, bottom]`의 모든 픽셀을 담을 수 있는 MATLAB 배열 크기 `[rows, columns]`(즉 `[높이, 너비]`)를 1×2 벡터로 반환합니다.

## 자주 쓰는 예시

```matlab
imageSize = SizeOfRect(stimRect);                    % [height, width] 반환
blankImage = zeros(imageSize, 'uint8');              % 사각형 크기의 빈 이미지 할당
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `rect` | 배열 크기를 구할 사각형 `[left, top, right, bottom]` | 필수 |

## 주의할 점

- MATLAB `size()` 규칙에 맞춰 `[rows, columns]`(세로, 가로) 순서의 1×2 벡터를 반환하므로, `[width, height]` 두 출력 인자를 반환하는 `RectSize`와 순서가 반대입니다.
- 반대로 이미지 행렬에서 Psychtoolbox 사각형을 얻으려면 `RectOfMatrix`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/SizeOfRect](https://psychtoolbox.org/docs/SizeOfRect) · 확인: 2026-12-26 · 관련: [RectOfMatrix](RectOfMatrix.md), [RectSize](RectSize.md), [RectHeight](RectHeight.md), [RectWidth](RectWidth.md)</sub>
