# SetRect — 네 경계 좌표로 사각형 벡터 생성

> 📘 원문 번역본: [SetRect — 원문 충실 번역](../../docs-full-ko/PsychRects/SetRect.md)

왼쪽·위쪽·오른쪽·아래쪽 좌표 네 개를 받아 `[left, top, right, bottom]` 형태의 4요소 행 벡터를 생성합니다. 벡터 리터럴 `[left, top, right, bottom]`과 완전히 동일하며 생성 의도를 코드에서 명확히 드러낼 때 사용합니다.

## 자주 쓰는 예시

```matlab
baseRect = SetRect(0, 0, 200, 150);                  % [0, 0, 200, 150]과 동일
stimRect = SetRect(100, 80, 300, 230);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `left` | 왼쪽 경계의 x 좌표 | 필수 |
| `top` | 위쪽 경계의 y 좌표 | 필수 |
| `right` | 오른쪽 경계의 x 좌표 | 필수 |
| `bottom` | 아래쪽 경계의 y 좌표 | 필수 |

## 주의할 점

- 네 좌표 인자를 모두 전달해야 하며 `left < right`·`top < bottom` 조건은 자동 검사하지 않으므로 좌표 순서에 주의합니다.
- 이미지 행렬 크기에 맞는 사각형을 바로 만들려면 `RectOfMatrix`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/SetRect](https://psychtoolbox.org/docs/SetRect) · 확인: 2026-12-26 · 관련: [RectOfMatrix](RectOfMatrix.md), [RectLeft](RectLeft.md), [RectTop](RectTop.md), [RectRight](RectRight.md), [RectBottom](RectBottom.md)</sub>
