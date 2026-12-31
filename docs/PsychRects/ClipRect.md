# ClipRect — 두 사각형의 겹치는 영역(교집합) 계산

> 📘 원문 번역본: [ClipRect — 원문 충실 번역](../../docs-full-ko/PsychRects/ClipRect.md)

두 사각형 `a`와 `b`가 겹치는 교집합 영역을 사각형으로 반환합니다. 두 사각형이 서로 겹치지 않으면 빈 사각형 `[0, 0, 0, 0]`을 반환합니다.

## 자주 쓰는 예시

```matlab
stimRect = [-50, 100, 150, 300];
visibleRect = ClipRect(stimRect, windowRect);        % 화면 밖으로 나간 부분을 잘라냄
hasOverlap = ~IsEmptyRect(visibleRect);              % 실제로 겹치는 영역이 있는지 판별
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `a` | 교집합을 구할 첫 번째 사각형 `[left, top, right, bottom]` | 필수 |
| `b` | 교집합을 구할 두 번째 사각형 `[left, top, right, bottom]` | 필수 |

## 주의할 점

- 두 관심 영역(ROI)이나 자극이 실제로 겹쳤는지 확인할 때는 `~IsEmptyRect(ClipRect(firstRect, secondRect))` 조합을 자주 사용합니다.
- 반대로 두 사각형을 모두 포함하는 최소 외접 사각형(합집합 경계)이 필요하면 `UnionRect`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/ClipRect](https://psychtoolbox.org/docs/ClipRect) · 확인: 2026-12-26 · 관련: [UnionRect](UnionRect.md), [IsEmptyRect](IsEmptyRect.md), [IsInRect](IsInRect.md)</sub>
