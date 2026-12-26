# ClipRect

- **원문 URL**: https://psychtoolbox.org/docs/ClipRect
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 원문 기반 한국어 설명·요약 (호출 문법, 두 사각형의 교집합 반환 및 겹치지 않을 때의 결과)

## 개요

`ClipRect`는 두 사각형 `a`와 `b`가 겹치는 영역(교집합, intersection)을 사각형으로 반환하는 함수입니다. (공식 소스 경로: `Psychtoolbox/PsychRects/ClipRect.m`)

```matlab
newRect = ClipRect(a, b)
```

## 매개변수 및 반환값

| 이름 | 구분 | 설명 |
|---|---|---|
| `a`, `b` | 입력 | 교집합을 구할 두 사각형 |
| `newRect` | 반환 | 두 사각형이 겹치는 영역의 사각형. 서로 떨어져 있어 겹치지 않으면 빈 사각형 `[0 0 0 0]`을 반환합니다. |

## 활용 참고

- 자극 사각형이 화면 영역(`windowRect`) 밖으로 삐져나가지 않도록 잘라내거나, 두 관심 영역(ROI)의 중첩 여부를 `IsEmptyRect(ClipRect(a, b))` 형태로 판별할 때 유용합니다.

## 관련 함수

- `UnionRect`, `IsEmptyRect`, `IsInRect`
