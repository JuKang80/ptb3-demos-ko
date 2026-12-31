# RectTop — 사각형의 위쪽 좌표(yTop) 인덱스 상수

> 📘 원문 번역본: [RectTop — 원문 충실 번역](../../docs-full-ko/PsychRects/RectTop.md)

Psychtoolbox 사각형 벡터 `[left, top, right, bottom]`에서 위쪽 좌표(`yTop`)의 위치 인덱스 `2`를 반환하는 상수 함수입니다. 숫자 인덱스 대신 사용해 코드 가독성을 높이고 `AdjoinRect`·`AlignRect`의 변 지정 인자로도 넘깁니다.

## 자주 쓰는 예시

```matlab
topY = windowRect(RectTop);                          % windowRect(2)와 동일
labelRect = AdjoinRect(labelRect, stimRect, RectTop);    % stimRect 위쪽 변에 이어 붙임
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(입력 인자 없음)* | 추가 인자 없이 호출해 위쪽 좌표 인덱스(`2`) 반환 | — |

## 주의할 점

- 사각형 네 요소는 순서대로 `RectLeft`(1), `RectTop`(2), `RectRight`(3), `RectBottom`(4)에 대응합니다.
- 화면 좌표계는 위쪽이 `0`이고 아래로 갈수록 값이 커지므로 정상적인 사각형에서는 `rect(RectTop) < rect(RectBottom)`입니다.

---
<sub>출처: [psychtoolbox.org/docs/RectTop](https://psychtoolbox.org/docs/RectTop) · 확인: 2026-12-26 · 관련: [RectLeft](RectLeft.md), [RectRight](RectRight.md), [RectBottom](RectBottom.md), [AdjoinRect](AdjoinRect.md), [AlignRect](AlignRect.md)</sub>
