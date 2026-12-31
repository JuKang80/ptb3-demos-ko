# AlignRect — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/AlignRect
> 확인 날짜: 2026-12-31
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [AlignRect — 기준 사각형의 변이나 중심에 정렬](../../docs/PsychRects/AlignRect.md)

---

##### > Psychtoolbox > PsychRects

```matlab
rect = AlignRect(rect, fixedRect, side1, [side2])
```

`rect`의 중심/위쪽/아래쪽/왼쪽/오른쪽을 `fixedRect`의 대응하는 변 또는 점에 맞추어 이동합니다. `"side1"`을 먼저 적용한 뒤 `"side2"`를 적용합니다. `side1`과 `side2`로 허용되는 값은 `'center'`, `'left'`, `'right'`, `'top'`, `'bottom'`입니다.

```matlab
r = AlignRect(r, screenRect, 'center', 'top');
```

하위 호환성을 위해 `1`, `2`, `3`, `4`, `5`도 허용합니다. 미리 정의된 상수 `RectLeft`, `RectRight`, `RectTop`, `RectBottom`을 사용할 수 있지만, 가운데 정렬(centering)용 이름 있는 상수는 없습니다.

---

### 관련 항목 (See also)

`PsychRects`

- 원문 파일 경로: `Psychtoolbox/PsychRects/AlignRect.m`
