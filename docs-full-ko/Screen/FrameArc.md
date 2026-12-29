# Screen('FrameArc') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-FrameArc
> 확인 날짜: 2026-12-29
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('FrameArc') — 사각형에 내접하는 호 외곽선 그리기](../../docs/Screen/FrameArc.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
Screen('FrameArc',windowPtr,[color],[rect],startAngle,arcAngle, [penWidth], [penHeight], [penMode])
```

사각형 `rect` 안에 내접하는 호(arc)를 그립니다. `'color'`는 각 픽셀에 채워 넣을 CLUT 인덱스(스칼라 또는 `[r g b]` 3원소 벡터)이며, 기본값은 해당 창의 `pixelSize`에 대한 표준 CLUT에서 검정색을 생성합니다. `'rect'`의 기본값은 전체 창입니다. 각도는 수직(12시 방향)에서 시계 방향으로 측정됩니다. `'penWidth'`와 `'penHeight'`는 사용할 펜의 너비와 높이입니다. `penWidth`는 `penHeight`와 같아야 하며, `'penMode'` 인자는 현재 무시됩니다.

### 관련 항목 (See also)

[DrawArc](DrawArc.md), [FillArc](FillArc.md)
