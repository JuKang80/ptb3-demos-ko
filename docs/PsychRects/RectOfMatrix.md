# RectOfMatrix — 이미지 행렬 크기에 맞는 사각형 생성

> 📘 원문 번역본: [RectOfMatrix — 원문 충실 번역](../../docs-full-ko/PsychRects/RectOfMatrix.md)

MATLAB 이미지 행렬의 크기를 읽어 `[0, 0, columns, rows]` 형태의 Psychtoolbox 사각형을 반환합니다. `imread`로 불러온 이미지의 원본 경계 사각형을 만들 때 유용합니다.

## 자주 쓰는 예시

```matlab
imageMatrix = imread('stimulus.png');
imageRect = RectOfMatrix(imageMatrix);               % [0, 0, 너비, 높이]
centeredRect = CenterRectOnPointd(imageRect, centerX, centerY);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `mat` | 경계 사각형을 구할 2D 또는 3D(RGB 등) 이미지 행렬 | 필수 |

## 주의할 점

- MATLAB 행렬은 `(행, 열) = (높이, 너비)` 순서이고 사각형은 `[left, top, right, bottom]` 순서이므로 직접 변환하다 축이 뒤바뀌는 실수를 예방합니다.
- 반대로 사각형에서 MATLAB 배열 크기 `[rows, columns]`를 얻으려면 `SizeOfRect`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/RectOfMatrix](https://psychtoolbox.org/docs/RectOfMatrix) · 확인: 2026-12-26 · 관련: [SetRect](SetRect.md), [SizeOfRect](SizeOfRect.md), [RectSize](RectSize.md), [CenterRectOnPointd](CenterRectOnPointd.md)</sub>
