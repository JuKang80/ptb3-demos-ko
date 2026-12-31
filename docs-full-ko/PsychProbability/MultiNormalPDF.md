# MultiNormalPDF — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/MultiNormalPDF
> 확인 날짜: 2026-12-31
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [MultiNormalPDF — 다변량 정규분포 확률밀도(PDF) 계산](../../docs/PsychProbability/MultiNormalPDF.md)

---

##### > Psychtoolbox > PsychProbability

```matlab
prob = NormalPDF(x, u, K)
```

(원문 문법 행에는 `NormalPDF`로 표기되어 있으며, 실제 함수명은 `MultiNormalPDF`입니다.)

`N(u, K)`에 따른 `p(x)`를 계산합니다. 벡터 `x`와 `u`는 열 벡터(column vector)여야 합니다.

공식은 Duda and Hart, page 23에서 가져왔습니다.

`K`가 특이 행렬(singular matrix)이면 올바르게 동작하지 않습니다. 차원 일치 여부(dimensional correctness)는 검사하지 않습니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychProbability/MultiNormalPDF.m`
