# Screen('FillRect')

> 📘 원문 번역본: [Screen('FillRect') — 원문 충실 번역](../../docs-full-ko/Screen/FillRect.md)

- **원문 URL**: https://psychtoolbox.org/docs/Screen-FillRect
- **확인 날짜**: 2026-12-22
- **번역 범위**: 공식 `Screen('FillRect')` 문서 전체 요약·재구성 (단일 사각형 채우기, 전체 화면 지우기 및 `Flip` 배경색 갱신 효과, 다중 사각형 일괄 채우기 행렬 형식). 단, `color`의 수치 범위(`0~255` vs `0~1`)와 1행 그레이스케일 다중 색상 지원 여부는 원문 미명시(`미확인`).

## 개요

`Screen('FillRect')`는 지정한 사각형 영역 `rect`를 지정 색상 `color`로 채웁니다.

```matlab
Screen('FillRect', windowPtr [,color] [,rect]);
```

## 단일 사각형 및 전체 화면 지우기

- **`color`**: 각 픽셀에 채울 CLUT 인덱스(스칼라), `[r g b]` 3원소 벡터, 또는 `[r g b a]` 4원소 벡터입니다. 생략 시 기본값은 해당 창의 `pixelSize` 표준 CLUT 기준 **흰색(white)**입니다.
- **`rect`**: 생략 시 기본값은 **창 전체**이므로 창을 지우는 용도로 사용할 수 있습니다.
- **중요한 부수 효과**: 창 전체를 지우면 해당 창의 **배경 지우기 색상(background clear color)**이 지정한 색상으로 바뀝니다. 즉, 이후 호출하는 `Screen('Flip')` 명령도 `Screen('FillRect')`에서 지정한 새 배경색으로 화면을 지우게 됩니다.

## 다중 사각형 일괄 채우기

한 프레임에 여러 사각형을 그려야 할 때는 개별 호출을 반복하는 대신 사각형 목록을 한 번에 전달하는 것이 훨씬 빠릅니다.

- **`rect` 형식 (`4행 × n열` 행렬)**: 각 열이 사각형 1개를 나타냅니다.
  - 원문 예시: 5번째 사각형의 경우 `rect(1, 5)` = 왼쪽 경계(`left`), `rect(2, 5)` = 위쪽 경계(`top`), `rect(3, 5)` = 오른쪽 경계(`right`), `rect(4, 5)` = 아래쪽 경계(`bottom`).
  - 원문 그대로: `rect(1,5)=left border of 5th rectange`
  - **[역주]** 원문에 `"rectange"`(`rectangle`의 오타)가 있습니다.
- **`color` 형식 (`3행 × n열` 또는 `4행 × n열` 행렬)**: 사각형마다 다른 색상을 지정할 때 사용하며, `i`번째 열이 `i`번째 사각형의 색상을 지정합니다.
  - 원문 그대로: `the i'th column specifiying the color of the i'th rectangle.`
  - **[역주]** 원문에 `"specifiying"`(`specifying`의 오타)이 있습니다.

## 원문 미확인 사항

- `Screen('ColorRange')` 설정에 따른 `color` 수치 범위(`0~255` vs `0~1`): `미확인`
- 창 전체 크기와 동일한 `rect`를 명시적으로 넘겼을 때도 이후 `Flip` 배경색이 변경되는지 여부: `미확인`
- 다중 사각형 채우기에서 `1행 × n열` 스칼라(그레이스케일) `color` 행렬 지원 여부: `미확인`

## 관련 함수

- `Screen('FrameRect')`
