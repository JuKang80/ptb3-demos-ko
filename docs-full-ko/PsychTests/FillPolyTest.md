# FillPolyTest — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/FillPolyTest
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [FillPolyTest — Screen('FillPoly') 오목 다각형 감지·렌더링 테스트](../../docs/PsychTests/FillPolyTest.md)

---

##### > Psychtoolbox > PsychTests

```matlab
FillPolyTest
```

`Screen('FillPoly')`의 속도와 정확성을 테스트합니다.

`Screen('FillPoly')`는 볼록(convex) 다각형과 오목(concave) 다각형을 모두 렌더링하지만 서로 다르게 처리합니다. 볼록 다각형은 `GL_POLYGON`을 사용해 빠르게 렌더링하고, 오목 다각형은 GLU 테셀레이터(tesselators)를 사용해 느리게 렌더링합니다.

`FillPolyTest`는 "나비(Butterfly)" 모양의 오목 다각형을 그려 `FillPoly`가 오목 다각형을 올바르게 감지하고 렌더링하는지 테스트합니다. `FillPoly`가 오목함을 감지하지 못하면 `GL_POLYGON`을 사용하게 되어 오목 다각형이 잘못 렌더링됩니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychTests/FillPolyTest.m`
