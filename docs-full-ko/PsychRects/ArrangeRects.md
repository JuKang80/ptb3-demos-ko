# ArrangeRects — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/ArrangeRects
> 확인 날짜: 2026-12-31
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [ArrangeRects — 여러 사각형을 창 안에 격자로 자동 배치](../../docs/PsychRects/ArrangeRects.md)

---

##### > Psychtoolbox > PsychRects

```matlab
cellRects = ArrangeRects(n, objectRect, windowRect, [rightToLeft]);
```

`windowRect` 크기의 창 안에 `objectRect` 크기의 객체 `n`개를 시각적으로 보기 좋게 배치하는 연속된 `n`개의 사각형(`rect`) 배열을 반환합니다. 반환되는 행렬의 각 행이 하나의 사각형입니다.

`rightToLeft` 인자가 전달되고 0이 아닌 값이면 각 셀이 오른쪽에서 왼쪽 순서(히브리어 문자와 같은 방향)로 정렬됩니다. 그렇지 않으면 왼쪽에서 오른쪽 순서(영어 문자와 같은 방향)로 정렬됩니다.

결과는 `objectRect`의 비율(proportions)에 따라 달라지며, `objectRect`의 크기와 위치와는 무관합니다.

---

### 관련 항목 (See also)

`PsychRects`

- 원문 파일 경로: `Psychtoolbox/PsychRects/ArrangeRects.m`
