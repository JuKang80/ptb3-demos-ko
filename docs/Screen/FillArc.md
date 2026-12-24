# Screen('FillArc')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-FillArc
- **확인 날짜**: 2026-12-23
- **번역 범위**: 공식 `Screen('FillArc')` 문서 전체 요약·재구성 (사각형 내접 호 영역 채우기, 기본 색상 `black`, 기본 `rect`, 수직 기준 시계 방향 각도 규칙). 단, 각도 단위(도 vs 라디안)·0° 기준 방향(상단 vs 하단)·음수 각도 처리, 3원소 `[r g b]` 색상 지원 여부, 채우기 기하 형태(부채꼴 vs 활꼴)는 원문 미기재(`미확인`).

## 개요

`Screen('FillArc')`는 지정한 사각형 영역 `rect`에 내접하는 호(arc) 영역의 내부를 `color`로 채워 그립니다.

```matlab
Screen('FillArc',windowPtr,[color],[rect],startAngle,arcAngle)
```

## 주요 인자

| 인자 | 기본값 | 설명 |
|---|---|---|
| `windowPtr` | (필수) | 채워진 호를 그릴 대상 창 핸들 |
| `color` | 검은색 (`black`, 해당 창 `pixelSize`의 표준 CLUT 기준) | 픽셀에 채울 CLUT 인덱스(원문 표기: 스칼라 또는 `[r g b a] triplet`) |
| `rect` | 창 전체 (`entire window`) | 호가 내접할 경계 사각형 |
| `startAngle` | (필수) | 호의 시작 각도 (수직선 기준 시계 방향 측정) |
| `arcAngle` | (필수) | 호가 펼쳐지는 각도 크기 (수직선 기준 시계 방향 측정) |

- 원문 그대로: `color`를 `"the clut index (scalar or [r g b a] triplet)"`로 설명하며, 기본값은 해당 창 `pixelSize`의 표준 CLUT 기준 **검은색(`black`)**입니다.
  - **[역주]** 원문에 `"[r g b a] triplet"`으로 적혀 있으나, `[r g b a]`는 3원소(`triplet`)가 아니라 알파(`a`)를 포함한 **4원소 벡터(RGBA)**입니다.
- **각도 측정 방향**: 원문은 각도가 **수직선 기준 시계 방향(clockwise from vertical)**으로 측정된다고 안내합니다.

## 원문 미확인 사항

- `startAngle`과 `arcAngle`의 명시적 단위(도/degree vs 라디안/radian), 수직 기준 0° 방향(위쪽 vs 아래쪽), 음수 각도 허용 여부: `미확인`
- 3원소 `[r g b]` 색상 벡터 전달 가능 여부: `미확인`
- `arcAngle`이 360° 이상일 때의 처리 및 내부 채우기 형태(타원 중심과 호를 잇는 부채꼴인지, 현으로 닫힌 활꼴인지): `미확인`

## 관련 함수

- `DrawArc`, `FrameArc`
