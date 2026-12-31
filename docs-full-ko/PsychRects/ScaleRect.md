# ScaleRect — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/ScaleRect
> 확인 날짜: 2026-12-31
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [ScaleRect — 사각형의 좌표를 가로·세로 배율로 확대·축소](../../docs/PsychRects/ScaleRect.md)

---

##### > Psychtoolbox > PsychRects

```matlab
r = ScaleRect(r, horizontalFactor, verticalFactor)
```

왼쪽(left)과 오른쪽(right) 좌표에 가로 배율 인자(`horizontalFactor`)를 곱하고, 위쪽(top)과 아래쪽(bottom) 좌표에 세로 배율 인자(`verticalFactor`)를 곱하여 사각형(`rect`)의 크기를 조절합니다. `Expand`와 `InsetRect`도 함께 참고합니다. 입력은 여러 사각형을 `M×4` 행렬로 이어 붙인 형태일 수 있습니다.

---

### 관련 항목 (See also)

`Expand`, `InsetRect`, `PsychRects`

- 원문 파일 경로: `Psychtoolbox/PsychRects/ScaleRect.m`
