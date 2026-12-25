# Screen('gluDisk')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-gluDisk
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 `Screen('gluDisk')` 문서 전체 요약·재구성 (호출 시그니처, 위치·색상·선택 반지름 인자 설명, 관련 함수). 단, `windowPtr` 허용 대상 창 유형, `color` 형식 및 값 범위, `(x, y)` 좌표계 기준, `size` 기본값·단위·허용 범위, 원판 분할 수 및 안티앨리어싱·성능 특성은 원문 미기재(`미확인`).

## 개요

`Screen('gluDisk')`는 지정한 위치 `(x, y)`에 지정한 색상(`color`)과 반지름(`size`)으로 점을 그리는 `Screen` 하위 명령입니다.

```matlab
Screen('gluDisk', windowPtr, color, x, y [,size]);
```

## 인자

| 인자 | 구분 | 기본값 | 설명 |
|---|---|---|---|
| `windowPtr` | 필수 | — | 점을 그릴 대상 창 핸들 (원문 본문에 상세 설명 미기재, `미확인`) |
| `color` | 필수 | — | 점에 적용할 색상 |
| `x` | 필수 | — | 점을 그릴 위치의 `x` 좌표 |
| `y` | 필수 | — | 점을 그릴 위치의 `y` 좌표 |
| `size` | 선택 | `미확인` | 점의 반지름(radius) |

- **[역주]** 원문에 다음과 같은 문법·표기 특이점이 있습니다:
  1. 본문 `"in specified 'color'"`에 정관사 `the`가 빠져 있으며(`in the specified 'color'`가 자연스러움), 좌표 표기 `(x,y)`에 쉼표 뒤 공백이 없습니다. 또한 첫 번째 인자 `windowPtr`에 대한 설명이 본문에 없습니다.
  2. 문서 하단 `See also` 제목이 `###See also:`로 공백 없이 작성되어 공식 웹 페이지에서도 마크다운 제목으로 파싱되지 않고 문자열 그대로 표시됩니다.
  3. 시그니처와 설명이 `Screen('glPoint')`와 매우 유사하지만, `Screen('glPoint')`의 `size`는 지름(diameter)인 반면 `Screen('gluDisk')`의 `size`는 **반지름(radius)**으로 정의되어 있으므로 혼동에 주의해야 합니다.

## 원문 미확인 사항

- `windowPtr`에 허용되는 창 유형(**온스크린 창**·오프스크린 창·텍스처 등): `미확인`
- `color` 인자의 허용 형식(스칼라·RGB·RGBA 벡터 여부 및 값 범위): `미확인`
- `(x, y)` 좌표계의 원점·단위 및 부동소수점 좌표 허용 여부: `미확인`
- `size` 생략 시 기본 반지름 값, 단위(픽셀 여부) 및 허용 범위: `미확인`
- 원판(disk) 렌더링 시 분할 수(slices/loops), 안티앨리어싱 적용 여부 및 `Screen('FillOval')`·`Screen('DrawDots')` 대비 성능 특성: `미확인`

## 관련 함수

- `FrameRect` (원문 `See also`)
