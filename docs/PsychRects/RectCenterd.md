# RectCenterd — 사각형의 부동소수점 중심 좌표 계산

> 📘 원문 번역본: [RectCenterd — 원문 충실 번역](../../docs-full-ko/PsychRects/RectCenterd.md)

사각형의 중심 좌표 `[x, y]`를 정수 반올림 없이 부동소수점 값 그대로 반환합니다. 서브픽셀 단위의 정밀한 자극 배치가 필요할 때 `CenterRectOnPointd`와 함께 사용합니다.

## 자주 쓰는 예시

```matlab
[centerX, centerY] = RectCenterd(windowRect);
targetRect = CenterRectOnPointd([0, 0, 100, 100], centerX, centerY);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `rect` | 중심을 구할 단일 사각형 `[left, top, right, bottom]` 또는 `4×n`·`n×4` 사각형 행렬 | 필수 |

## 주의할 점

- `RectCenter`와 동작은 같지만 반올림을 생략하므로 짝수·홀수 픽셀 경계에서도 정확한 중심을 유지합니다.
- 반드시 두 출력 인자 `[centerX, centerY]`로 받아야 하며, `4×n` 또는 `n×4` 행렬로 여러 사각형의 중심을 한 번에 계산할 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/RectCenterd](https://psychtoolbox.org/docs/RectCenterd) · 확인: 2026-12-26 · 관련: [RectCenter](RectCenter.md), [CenterRectOnPoint](CenterRectOnPoint.md), [CenterRectOnPointd](CenterRectOnPointd.md)</sub>
