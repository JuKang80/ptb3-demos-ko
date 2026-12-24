# Screen('FillPoly')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-FillPoly
- **확인 날짜**: 2026-12-23
- **번역 범위**: 공식 `Screen('FillPoly')` 문서 전체 요약·재구성 (다각형 내부 채우기, `pointList` 꼭짓점 형식, `isConvex` 최적화 플래그, 볼록·오목·자기교차 다각형별 성능 특성 및 전처리 권고). 단, `isConvex` 생략 시 기본 판별 기준과 오지정 시 동작, 최소 꼭짓점 수·자동 폐합 여부, `color` 기본값 산출 기준은 원문 미기재(`미확인`).

## 개요

`Screen('FillPoly')`는 `pointList`로 정의된 다각형(polygon)의 내부를 `color`로 채워 그립니다.

```matlab
Screen('FillPoly', windowPtr [,color], pointList [, isConvex]);
```

## 주요 인자

| 인자 | 기본값 | 설명 |
|---|---|---|
| `windowPtr` | (필수) | 다각형을 그릴 대상 창 핸들 |
| `color` | 흰색 (`white`) | 픽셀에 채울 CLUT 인덱스(스칼라, `[r g b]` 또는 `[r g b a]` 벡터) |
| `pointList` | (필수) | 꼭짓점 좌표 행렬. 각 행(row)이 꼭짓점 하나의 `(x, y)` 좌표를 지정 |
| `isConvex` | (선택) | 다각형이 볼록(convex)이면 `1`, 오목(concave)이면 `0`으로 지정해 볼록성 검사를 생략하는 힌트 플래그 |

- **`isConvex` 활용**: 타이밍에 민감한 스크립트에서 다각형의 볼록 여부를 미리 알고 있다면 `isConvex`를 `1`(볼록) 또는 `0`(오목)으로 명시해 내부 볼록성 판별 연산을 건너뛰고 계산 시간을 소폭 절약할 수 있습니다.

## 성능 특성 및 주의사항

채워진 다각형 그리기는 연산량이 많고 느린 작업이며, 다각형의 기하 형태에 따라 속도 차이가 매우 큽니다.

| 다각형 유형 | 원문 기준 상대 속도 |
|---|---|
| 볼록 다각형 (convex) | 비교적 빠름 (`pretty fast`) |
| 오목하지만 자기교차하지 않는 다각형 (concave, non-self-intersecting) | 훨씬 느림 (**`30`배 이상 느림**, `> 30x slower`) |
| 오목하며 자기교차하는 다각형 (concave, self-intersecting) | 극도로 느림 (예: **`2000`배 이상 느림**, `> 2000 times slower`) |

- **최적화 권고**: 원문 그대로 `"very irregular polygons with may points"`(점이 많은 매우 불규칙한 다각형)을 그려야 한다면 `FillPoly`에 바로 넘기기 전에 전처리(preprocess)하여 더 볼록하고 규칙적인 다각형들의 연속으로 분할하거나, 해당 다각형 형태에 최적화된 별도의 사용자 정의 그리기 함수를 사용하는 편이 좋습니다.
  - **[역주]** 원문에 `"with may points"`(`many`의 오타)가 있습니다.

## 원문 미확인 사항

- `isConvex` 생략 시 내부 볼록성 판별의 구체적 동작 및 실제 오목 다각형에 `isConvex = 1`을 잘못 지정했을 때의 렌더링 결과: `미확인`
- `pointList`의 최소 꼭짓점 개수, 마지막 꼭짓점과 첫 꼭짓점의 자동 연결(폐합) 여부, 단일 호출로 여러 다각형을 동시에 그릴 수 있는지 여부: `미확인`
- `color` 기본값(`white`)이 창 `pixelSize`의 표준 CLUT 기준인지 여부: `미확인`

## 관련 함수

- `FramePoly`
