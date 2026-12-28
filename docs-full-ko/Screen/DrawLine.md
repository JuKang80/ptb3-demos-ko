# Screen('DrawLine') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-DrawLine
> 확인 날짜: 2026-12-29
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('DrawLine') — 두 점을 잇는 직선 하나 그리기](../../docs/Screen/DrawLine.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
Screen('DrawLine', windowPtr [,color], fromH, fromV, toH, toV [,penWidth]);
```

직선을 하나 그립니다. `"color"`는 각 픽셀에 채워 넣을 CLUT 인덱스(스칼라 또는 `[r g b a]` 벡터)이며, 기본값은 검정색을 생성합니다. `"fromH"`와 `"fromV"`는 각각 시작점의 x 좌표와 y 좌표입니다. `"toH"`와 `"toV"`는 각각 끝점의 x 좌표와 y 좌표입니다. `"penWidth"`의 기본값은 `1`입니다.

### 관련 항목 (See also)

[DrawLines](DrawLines.md)
