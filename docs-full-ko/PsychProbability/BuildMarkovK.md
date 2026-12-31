# BuildMarkovK — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/BuildMarkovK
> 확인 날짜: 2026-12-31
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [BuildMarkovK — 마르코프 과정 공분산 행렬 생성](../../docs/PsychProbability/BuildMarkovK.md)

---

##### > Psychtoolbox > PsychProbability

```matlab
K = BuildMarkovK(n, r, var)
K = BuildMarkovK(r, var)
```

Pratt(pp. 131 이하)에 정의된 마르코프 과정(Markov process)의 공분산 행렬을 생성합니다.

이 루틴은 두 가지 호출 형식을 지원합니다. 첫 번째 형식에서는 세 개의 인자를 전달하며, 모든 확률변수가 동일한 분산을 가진다고 가정합니다. 따라서 전달되는 `var`는 스칼라입니다.

두 번째 형식에서는 전달되는 `var`가 개별 확률변수들의 분산을 담은 열 벡터입니다.

---

### 변경 이력 (History)

- `8/19/94 dhb`: 최초 작성.
- `2/6/96 dhb`: 두 번째 호출 형식 추가.
- `7/24/04 awi`: 코드 정리(cosmetic).

---

- 원문 파일 경로: `Psychtoolbox/PsychProbability/BuildMarkovK.m`
