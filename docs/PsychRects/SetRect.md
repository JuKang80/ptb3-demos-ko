# SetRect

- **원문 URL**: https://psychtoolbox.org/docs/SetRect
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 원문 기반 한국어 설명·요약 (호출 문법, 좌표 순서 및 동등한 MATLAB 벡터 표현)

## 개요

`SetRect`는 지정한 네 경계 좌표(`left`, `top`, `right`, `bottom`)로 Psychtoolbox 사각형 벡터를 생성하는 함수입니다. (공식 소스 경로: `Psychtoolbox/PsychRects/SetRect.m`)

```matlab
newRect = SetRect(left, top, right, bottom);
```

## 매개변수 및 반환값

| 이름 | 구분 | 설명 |
|---|---|---|
| `left` | 입력 | 왼쪽 경계의 x 좌표 |
| `top` | 입력 | 위쪽 경계의 y 좌표 |
| `right` | 입력 | 오른쪽 경계의 x 좌표 |
| `bottom` | 입력 | 아래쪽 경계의 y 좌표 |
| `newRect` | 반환 | `[left, top, right, bottom]` 형태의 4요소 행 벡터 |

## 동작 및 참고

- 내부적으로 `newRect = [left, top, right, bottom];`과 완전히 동일합니다.
- 사각형 생성 의도를 코드에서 명시적으로 드러내고 싶을 때 `[0, 0, width, height]` 대신 `SetRect(0, 0, width, height)`처럼 사용합니다.

## 관련 함수

- `RectOfMatrix`, `RectLeft`, `RectTop`, `RectRight`, `RectBottom`
