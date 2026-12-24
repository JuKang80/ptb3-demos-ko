# Screen('FramePoly')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-FramePoly
- **확인 날짜**: 2026-12-23
- **번역 범위**: 공식 `Screen('FramePoly')` 문서 전체 요약·재구성 (다각형 외곽선 그리기, `color` 기본값 흰색 및 형식, `pointList` 행렬 구조). 단, 시그니처에 포함된 `penWidth`의 설명·기본값, `[r g b]` 3원소 색상 지원 여부, 다각형 자동 닫힘 여부는 원문 미기재(`미확인`).

## 개요

`Screen('FramePoly')`는 지정한 꼭짓점 목록으로 구성된 다각형(polygon)의 외곽선(frame)을 그립니다.

```matlab
Screen('FramePoly', windowPtr [,color], pointList [,penWidth]);
```

## 주요 인자

| 인자 | 기본값 | 설명 |
|---|---|---|
| `windowPtr` | (필수) | 다각형 외곽선을 그릴 대상 창 핸들 |
| `color` | 흰색 (`white`) | 각 픽셀에 채울 CLUT 인덱스(스칼라 또는 `[r g b a]` 벡터) |
| `pointList` | (필수) | 꼭짓점 좌표 행렬. 각 행(row)이 꼭짓점 하나의 `(x, y)` 좌표를 지정 |
| `penWidth` | `미확인` | 시그니처에는 선택 인자로 기재되어 있으나 본문 설명 누락(`미확인`) |

## 동작 및 원문 유의사항

- **색상 지정**: `color`는 스칼라 또는 `[r g b a]` 벡터 형태의 CLUT 인덱스이며, 생략하면 기본값으로 **흰색(white)**이 적용됩니다.
- **꼭짓점 행렬**: `pointList`는 행렬 형태로 전달하며, 각 행이 다각형 꼭짓점 하나의 `(x, y)` 좌표를 나타냅니다.
- **`penWidth` 설명 누락**: 함수 시그니처에 선택 인자 `[,penWidth]`가 포함되어 있지만, 공식 문서 본문에는 `penWidth`에 대한 설명과 기본값이 전혀 기재되어 있지 않습니다.
  - **[역주]** 시그니처에 명시된 `penWidth` 인자의 역할·단위·기본값이 원문 본문에서 누락되어 있습니다. 또한 `color` 설명에서 3원소 `[r g b]` 표기가 생략되어 있습니다.

## 원문 미확인 사항

- `penWidth` 인자의 의미, 단위(픽셀 여부), 기본값 및 허용 범위: `미확인`
- `color` 인자의 `[r g b]` 3원소 벡터 지원 여부: `미확인`
- `pointList`의 마지막 꼭짓점과 첫 꼭짓점이 자동으로 연결되어 닫히는지 여부 및 최소 필요 꼭짓점 수: `미확인`
- 다중 다각형(multiple polygons) 일괄 그리기 지원 여부: `미확인`

## 관련 함수

- `FillPoly`
