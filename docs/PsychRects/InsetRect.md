# InsetRect — 사각형의 네 변을 지정 픽셀만큼 안쪽으로 축소

> 📘 원문 번역본: [InsetRect — 원문 충실 번역](../../docs-full-ko/PsychRects/InsetRect.md)

사각형의 좌우 변을 `dh`, 상하 변을 `dv`만큼 안쪽으로 밀어 넣어 크기를 줄입니다. 음수를 전달하면 반대로 바깥쪽으로 확장합니다.

## 자주 쓰는 예시

```matlab
outerRect = [100, 100, 400, 300];
innerRect = InsetRect(outerRect, 20, 15);            % 좌우 20px, 상하 15px 안쪽 여백 적용
expandedRect = InsetRect(outerRect, -10, -10);       % 음수로 사방 10px 바깥 확장
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `r` | 크기를 조절할 사각형 `[left, top, right, bottom]` | 필수 |
| `dh` | 좌우 변을 안쪽으로 밀어 넣는 픽셀 수 (양수: 축소, 음수: 확장) | 필수 |
| `dv` | 상하 변을 안쪽으로 밀어 넣는 픽셀 수 (양수: 축소, 음수: 확장) | 필수 |

## 주의할 점

- 양수 방향이 확장인 `GrowRect`와 부호가 정반대입니다.
- 좌우·상하 양쪽에서 각각 줄어들므로 너비는 `2 * dh`, 높이는 `2 * dv`만큼 감소하며, 사각형 크기보다 크게 줄이면 역전된 빈 사각형이 될 수 있습니다.
- 픽셀 가산이 아니라 배율(곱셈)로 크기를 바꾸려면 `ScaleRect`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/InsetRect](https://psychtoolbox.org/docs/InsetRect) · 확인: 2026-12-26 · 관련: [GrowRect](GrowRect.md), [ScaleRect](ScaleRect.md), [IsEmptyRect](IsEmptyRect.md)</sub>
