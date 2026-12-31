# IsEmptyRect — 사각형이 비어 있는지 판별

> 📘 원문 번역본: [IsEmptyRect — 원문 충실 번역](../../docs-full-ko/PsychRects/IsEmptyRect.md)

사각형의 면적이 없거나 좌표가 역전된 빈 사각형인지 검사합니다. 비어 있으면 `1`, 유효한 면적을 가지면 `0`을 반환합니다.

## 자주 쓰는 예시

```matlab
overlapRect = ClipRect(firstRect, secondRect);
if IsEmptyRect(overlapRect)
    disp('두 사각형이 겹치지 않습니다.');
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `a` | 비어 있는지 검사할 사각형 `[left, top, right, bottom]` | 필수 |

## 주의할 점

- `right <= left` 또는 `bottom <= top` 중 하나라도 해당하면 빈 사각형(`1`)으로 판정합니다.
- `ClipRect`로 교집합을 구한 뒤 실제 겹침 여부를 판별하거나, `InsetRect`·`GrowRect`로 축소한 사각형의 유효성을 검증할 때 주로 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/IsEmptyRect](https://psychtoolbox.org/docs/IsEmptyRect) · 확인: 2026-12-26 · 관련: [ClipRect](ClipRect.md), [IsInRect](IsInRect.md), [RectWidth](RectWidth.md), [RectHeight](RectHeight.md)</sub>
