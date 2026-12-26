# AlignRect

- **원문 URL**: https://psychtoolbox.org/docs/AlignRect
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 원문 기반 한국어 설명·요약 (호출 문법, 정렬 기준 문자열 및 숫자 호환 인자, 사용 예시)

## 개요

`AlignRect`는 한 사각형(`rect`)의 중심 또는 특정 변을 기준 사각형(`fixedRect`)의 대응하는 중심·변에 맞도록 이동하는 함수입니다. (공식 소스 경로: `Psychtoolbox/PsychRects/AlignRect.m`)

```matlab
rect = AlignRect(rect, fixedRect, side1, [side2])
```

## 매개변수 및 반환값

| 이름 | 구분 | 설명 |
|---|---|---|
| `rect` | 입력 / 반환 | 정렬 대상 사각형. 반환값은 정렬이 적용된 사각형입니다. |
| `fixedRect` | 입력 | 정렬 기준이 되는 사각형(예: 온스크린 창의 `screenRect`) |
| `side1` | 입력 | 먼저 적용할 정렬 기준. 허용 문자열은 `'center'`, `'left'`, `'right'`, `'top'`, `'bottom'`입니다. |
| `side2` | 선택 입력 | `side1` 적용 후 추가로 적용할 두 번째 정렬 기준(허용 문자열은 `side1`과 동일) |

## 사용 예시 및 주의사항

```matlab
r = AlignRect(r, screenRect, 'center', 'top');
```

- `side1` 정렬을 먼저 수행한 뒤 `side2` 정렬을 순서대로 적용합니다. 위 예시는 사각형 `r`을 화면(`screenRect`)의 가로 중앙·상단에 맞춥니다.
- 하위 호환성을 위해 숫자 `1`, `2`, `3`, `4`, `5`도 허용하며, 미리 정의된 상수 `RectLeft`, `RectRight`, `RectTop`, `RectBottom`을 사용할 수 있습니다. 다만 중앙 정렬(`'center'`)에 해당하는 이름 상수는 없습니다.

## 관련 함수

- `AdjoinRect`, `CenterRect`, `RectLeft`, `RectRight`, `RectTop`, `RectBottom`
