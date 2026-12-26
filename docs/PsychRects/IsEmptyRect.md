# IsEmptyRect

- **원문 URL**: https://psychtoolbox.org/docs/IsEmptyRect
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 원문 기반 한국어 설명·요약 (호출 문법, 빈 사각형 판정 기준 및 반환값)

## 개요

`IsEmptyRect`는 주어진 사각형 `a`가 비어 있는지(면적 없음 또는 역전된 좌표인지) 판별해 비어 있으면 `1`, 그렇지 않으면 `0`을 반환하는 함수입니다. (공식 소스 경로: `Psychtoolbox/PsychRects/IsEmptyRect.m`)

```matlab
isEmpty = IsEmptyRect(a)
```

## 매개변수 및 반환값

| 이름 | 구분 | 설명 |
|---|---|---|
| `a` | 입력 | 검사할 사각형(`[left, top, right, bottom]`) |
| `isEmpty` | 반환 | 사각형이 비어 있으면 `1`, 유효한 면적을 가지면 `0` |

## 빈 사각형 판정 기준

- 원문은 Apple의 *Inside Macintosh* 정의를 인용해 다음 중 하나라도 해당하면 빈 사각형으로 간주한다고 설명합니다.
  - `bottom <= top` (아래쪽 좌표가 위쪽 좌표보다 작거나 같은 경우)
  - `right <= left` (오른쪽 좌표가 왼쪽 좌표보다 작거나 같은 경우)
- `ClipRect`로 두 사각형의 교집합을 구한 뒤 실제로 겹쳤는지 확인할 때 자주 함께 사용합니다.

## 관련 함수

- `ClipRect`, `IsInRect`, `RectWidth`, `RectHeight`
