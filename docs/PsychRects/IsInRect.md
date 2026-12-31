# IsInRect — 좌표 (x, y)가 사각형 안에 있는지 판별

> 📘 원문 번역본: [IsInRect — 원문 충실 번역](../../docs-full-ko/PsychRects/IsInRect.md)

지정한 점 `(x, y)`가 사각형 영역 내부에 포함되는지 검사해 안쪽이면 `1`, 바깥이면 `0`을 반환합니다. 마우스 클릭 버튼 판정이나 시선 추적 관심 영역(ROI) 검사에 자주 사용합니다.

## 자주 쓰는 예시

```matlab
[mouseX, mouseY] = GetMouse(window);
buttonRect = [400, 300, 600, 380];
isInside = IsInRect(mouseX, mouseY, buttonRect);     % 커서가 버튼 영역 안에 있으면 1
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `x`, `y` | 포함 여부를 확인할 점의 가로·세로 픽셀 좌표 | 필수 |
| `rect` | 기준 영역 사각형 `[left, top, right, bottom]` | 필수 |

## 주의할 점

- 사각형 네 변의 경계선 좌표(`x == left` 또는 `right`, `y == top` 또는 `bottom`)도 내부(`1`)로 포함해 판정합니다.
- 마우스 좌표를 비교할 때는 `GetMouse(window)`처럼 사각형과 같은 창·화면 좌표계에서 좌표를 읽어야 어긋나지 않습니다.

---
<sub>출처: [psychtoolbox.org/docs/IsInRect](https://psychtoolbox.org/docs/IsInRect) · 확인: 2026-12-26 · 관련: [IsEmptyRect](IsEmptyRect.md), [ClipRect](ClipRect.md), [GetMouse](../PsychBasic/GetMouse.md)</sub>
