# OffsetRect — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/OffsetRect
> 확인 날짜: 2026-12-31
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [OffsetRect — 사각형을 지정한 (x, y)만큼 평행 이동](../../docs/PsychRects/OffsetRect.md)

---

##### > Psychtoolbox > PsychRects

```matlab
newRect = OffsetRect(oldRect, x, y)
```

전달된 사각형(`rect`) 행렬을 지정한 가로(`x`) 및 세로(`y`) 이동량만큼 오프셋(평행 이동)합니다. 예를 들어 `n`개의 서로 다른 이동량("shifts")을 담은 열 벡터 `x`와 `y`를 전달할 수도 있으며, 이 경우 함수는 `oldRect`의 복사본 `n`개를 각각 `x`와 `y`의 이동량 중 하나씩 적용해 이동한 결과로 반환합니다.

또는 단일 스칼라 `x`, `y` 이동량을 지정하되, 여러 사각형으로 이루어진 행렬 전체(`oldRect`)에 이를 적용할 수도 있습니다. 즉, 수많은 사각형에 공통 오프셋을 한 번에 적용합니다.

---

### 관련 항목 (See also)

`PsychRects`

- 원문 파일 경로: `Psychtoolbox/PsychRects/OffsetRect.m`
