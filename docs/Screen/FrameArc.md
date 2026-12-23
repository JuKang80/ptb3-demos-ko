# Screen('FrameArc')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-FrameArc
- **확인 날짜**: 2026-12-23
- **번역 범위**: 공식 `Screen('FrameArc')` 문서 전체 요약·재구성 (사각형 내접 호 외곽선 그리기, 색상 기본값 검은색, 각도 기준, `penWidth`·`penHeight` 동일 제약 및 `penMode` 무시 안내). 단, 각도 단위, RGBA 4원소 색상 지원 여부, `penWidth`·`penHeight` 수치 기본값, 다중 호 일괄 그리기 지원 여부는 원문 미기재(`미확인`).

## 개요

`Screen('FrameArc')`는 지정한 사각형 영역 `rect`에 내접하는 호(arc)의 외곽선을 그립니다.

```matlab
Screen('FrameArc',windowPtr,[color],[rect],startAngle,arcAngle, [penWidth], [penHeight], [penMode])
```

## 주요 인자

| 인자 | 기본값 | 설명 |
|---|---|---|
| `windowPtr` | (필수) | 호를 그릴 대상 창 핸들 |
| `color` | 검은색 (`black`, 해당 창 `pixelSize`의 표준 CLUT 기준) | 각 픽셀에 채울 CLUT 인덱스(스칼라 또는 `[r g b]` 3원소 벡터) |
| `rect` | 창 전체 (`entire window`) | 호가 내접할 경계 사각형 |
| `startAngle` | (필수) | 호의 시작 각도(수직 방향 기준 시계 방향으로 측정) |
| `arcAngle` | (필수) | 호가 펼쳐지는 각도(수직 방향 기준 시계 방향으로 측정) |
| `penWidth` | `미확인` | 사용할 펜의 너비(`penHeight`와 같아야 함) |
| `penHeight` | `미확인` | 사용할 펜의 높이(`penWidth`와 같아야 함) |
| `penMode` | `미확인` | 현재 무시됨(`currently ignored`) |

## 동작 및 주의사항

- **기본 색상**: `color`를 생략하면 해당 창 `pixelSize`의 표준 CLUT 기준으로 **검은색(black)**이 사용됩니다. 원문 그대로 `"'color' is the clut index (scalar or [r g b] triplet) ... with the standard CLUT for this window's pixelSize"`로 안내합니다.
  - **[역주]** 같은 문장 안에서 `"clut"`(소문자)과 `"CLUT"`(대문자) 표기가 혼용되어 있으며, `[r g b]` 3원소만 기재되어 `[r g b a]` 4원소 지원 여부는 본 문서에 명시되어 있지 않습니다.
- **각도 기준**: `startAngle`과 `arcAngle`은 모두 **수직 방향(vertical)에서 시계 방향(clockwise)**으로 측정합니다.
- **펜 크기 및 모드 제약**:
  - `penWidth`와 `penHeight`는 사용할 펜의 너비와 높이를 지정하며, **두 값은 반드시 같아야 합니다(`penWidth` = `penHeight`)**.
  - `penMode` 인자는 현재 무시됩니다.

## 원문 미확인 사항

- `startAngle`, `arcAngle`의 각도 단위(도/라디안) 및 음수 각도 지정 시 동작: `미확인`
- `color` 인자의 `[r g b a]` 4원소 RGBA 벡터 지원 여부: `미확인`
- `penWidth`, `penHeight` 생략 시 기본 픽셀 두께 및 두 값이 다를 때의 처리 방식: `미확인`
- `penWidth > 1`일 때 선 두께가 `rect` 경계 안쪽·바깥쪽·중앙 중 어느 기준으로 그려지는지: `미확인`
- 다중 호(multiple arcs) 일괄 그리기 지원 여부: `미확인`

## 관련 함수

- `DrawArc`
- `FillArc`
