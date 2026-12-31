# ChiSquarePDF — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/ChiSquarePDF
> 확인 날짜: 2026-12-31
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [ChiSquarePDF — 카이제곱 확률밀도함수(PDF) 계산](../../docs/PsychProbability/ChiSquarePDF.md)

---

##### > Psychtoolbox > PsychProbability

```matlab
pdf = ChiSquarePDF(x, df)
```

자유도가 `df`일 때 값 `x`에서의 카이제곱(ChiSquare) 확률밀도함수(PDF) 값을 반환합니다. `x`는 행렬일 수 있습니다. `df`는 반드시 스칼라여야 합니다.

Ronald J. Tallarida, *Pocket Book of Integrals and Mathematical Functions*, CRC Press, 1991, p. 103을 기반으로 합니다.

원저자: Denis G. Pelli, 1993

---

### 변경 이력 (History)

- `5/19/96 dhb`: 외관상 코드 정리(cosmetic changes).
- `7/24/04 awi`: 코드 정리(cosmetic).

---

- 원문 파일 경로: `Psychtoolbox/PsychProbability/ChiSquarePDF.m`
