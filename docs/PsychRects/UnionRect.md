# UnionRect — 두 사각형을 모두 포함하는 최소 외접 사각형 계산

> 📘 원문 번역본: [UnionRect — 원문 충실 번역](../../docs-full-ko/PsychRects/UnionRect.md)

두 사각형 `a`와 `b`를 모두 감싸는 가장 작은 사각형(최소 외접 사각형, bounding rect)을 반환합니다. 여러 자극이 차지하는 전체 영역이나 함께 지워야 할 최소 범위를 구할 때 유용합니다.

## 자주 쓰는 예시

```matlab
leftStimRect = [100, 100, 200, 200];
rightStimRect = [250, 150, 350, 280];
boundRect = UnionRect(leftStimRect, rightStimRect);  % [100, 100, 350, 280]
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `a` | 합집합 외접 경계를 구할 첫 번째 사각형 `[left, top, right, bottom]` | 필수 |
| `b` | 합집합 외접 경계를 구할 두 번째 사각형 `[left, top, right, bottom]` | 필수 |

## 주의할 점

- 두 사각형이 겹치는 교집합 영역을 구하려면 `ClipRect`를 사용합니다.
- 두 사각형이 서로 떨어져 있어도 사이의 빈 공간을 포함한 하나의 외접 사각형을 반환합니다.

---
<sub>출처: [psychtoolbox.org/docs/UnionRect](https://psychtoolbox.org/docs/UnionRect) · 확인: 2026-12-26 · 관련: [ClipRect](ClipRect.md), [IsEmptyRect](IsEmptyRect.md), [CenterRectArrayOnPoint](CenterRectArrayOnPoint.md)</sub>
