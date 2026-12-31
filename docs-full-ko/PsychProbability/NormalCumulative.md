# NormalCumulative — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/NormalCumulative
> 확인 날짜: 2026-12-31
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [NormalCumulative — 단변량 정규 누적분포함수(CDF) 계산](../../docs/PsychProbability/NormalCumulative.md)

---

##### > Psychtoolbox > PsychProbability

```matlab
function prob = NormalCumulative(x, u, var)
```

`N(u, var)` 분포에서 추출한 표본이 `x`보다 작을 확률을 계산합니다.

---

### 변경 이력 (History)

- `6/25/96 dhb`: 새로운 `erf` 규약에 맞게 수정.
- `7/24/04 awi`: 코드 정리(cosmetic).

---

- 원문 파일 경로: `Psychtoolbox/PsychProbability/NormalCumulative.m`
