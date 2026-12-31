# CenterRectOnPointd — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/CenterRectOnPointd
> 확인 날짜: 2026-12-31
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [CenterRectOnPointd — 사각형 중심을 지정 좌표로 이동 (부동소수점)](../../docs/PsychRects/CenterRectOnPointd.md)

---

##### > Psychtoolbox > PsychRects

```matlab
newRect = CenterRectOnPointd(rect, x, y)
```

`CenterRectOnPointd`는 사각형(`rect`)이 지정한 `x`, `y` 위치를 중심으로 오도록 오프셋을 적용해 이동합니다. 사각형의 중심은 `RectCenterd`가 보고하는 기준을 따릅니다. 정수 픽셀 위치로 반올림된 결과 대신 부동소수점 결과를 반환한다는 점만 제외하면 `CenterRectOnPoint`와 동일합니다.

---

### 관련 항목 (See also)

`PsychRects`, `RectCenter`, `RectCenterd`

- 원문 파일 경로: `Psychtoolbox/PsychRects/CenterRectOnPointd.m`
