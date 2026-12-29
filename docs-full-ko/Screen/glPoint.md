# Screen('glPoint') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-glPoint
> 확인 날짜: 2026-12-30
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('glPoint') — 지정 위치에 단일 점 그리기](../../docs/Screen/glPoint.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
Screen('glPoint', windowPtr, color, x, y [,size]);
```

지정한 위치 `'x'`, `'y'`에 요청한 색상 `'color'`와 선택적 지름 `'size'`로 점 하나를 그립니다. 랜덤 도트 필드(random dot field)처럼 많은 점을 그릴 때는 대신 `Screen('DrawDots')`를 사용하세요.

### 관련 항목 (See also)

[FrameRect](FrameRect.md)
