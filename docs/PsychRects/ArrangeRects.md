# ArrangeRects

- **원문 URL**: https://psychtoolbox.org/docs/ArrangeRects
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 원문 기반 한국어 설명·요약 (호출 문법, 반환 형식, 배열 방향 옵션 및 크기 독립성)

## 개요

`ArrangeRects`는 `windowRect` 크기 영역 안에 `objectRect` 비율을 가진 `n`개의 객체를 시각적으로 균형 있게 배치할 수 있도록 연속된 `n`개의 사각형 배열을 계산하는 함수입니다. (공식 소스 경로: `Psychtoolbox/PsychRects/ArrangeRects.m`)

```matlab
cellRects = ArrangeRects(n, objectRect, windowRect, [rightToLeft])
```

## 매개변수 및 반환값

| 이름 | 구분 | 설명 |
|---|---|---|
| `n` | 입력 | 배치할 객체(셀)의 개수 |
| `objectRect` | 입력 | 각 객체의 종횡비(비율)를 나타내는 사각형 |
| `windowRect` | 입력 | 전체 배치가 들어갈 창 영역의 사각형 |
| `rightToLeft` | 선택 입력 | 0이 아닌 값을 전달하면 셀 순서를 오른쪽에서 왼쪽(히브리어 표기 방향)으로 배치합니다. 생략하거나 0이면 왼쪽에서 오른쪽(영어 표기 방향)으로 배치합니다. |
| `cellRects` | 반환 | `n`개의 연속된 사각형이 담긴 행렬. 각 행(row)이 하나의 사각형(`[left, top, right, bottom]`)에 해당합니다. |

## 동작 특징

- 배치 결과는 `objectRect`의 **가로·세로 비율(proportions)**에만 의존하며, `objectRect`의 절대 크기나 현재 위치와는 무관합니다.
- 여러 개의 선택지·시각 탐색 자극·격자형 카드 자극을 온스크린 창 전체에 보기 좋게 나누어 배치할 때 편리합니다.

## 관련 함수

- `CenterRect`, `AlignRect`, `SetRect`
