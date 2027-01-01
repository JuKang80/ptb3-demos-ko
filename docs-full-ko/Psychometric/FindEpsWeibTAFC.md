# FindEpsWeibTAFC — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/FindEpsWeibTAFC
> 확인 날짜: 2027-01-01
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [FindEpsWeibTAFC — TAFC Weibull 목표 정답률의 QUEST epsilon 계산](../../docs/Psychometric/FindEpsWeibTAFC.md)

---

##### > Psychtoolbox > Psychometric

```matlab
epsilon = FindEpsWeibTAFC(pCorrect, beta)
```

특정 정답률(percent correct)에 대응하는 `epsilon`을 계산합니다. 주로 QUEST와 함께 사용합니다.

이 함수는 `QUEST('Epsilon')`이 수행하는 계산보다 유연성이 낮은 버전입니다. 이 루틴은 `gamma`, `delta` 또는 심리측정 함수의 변경을 허용하지 않습니다. `gamma = 0.5`, `delta = 0`, Weibull 함수 조건에서 `QUEST('Epsilon')`이 계산하는 값과 일치합니다.

`delta`와 `gamma`를 매개변수로 포함하도록 수정하는 것은 어렵지 않지만, `QUEST('Epsilon')`이 이미 그 역할을 충분히 수행합니다.

---

### 변경 이력 (History)

- `8/26/94 ccc, dhb`: 최초 작성.
- `8/30/94 dhb`: `QUEST('Epsilon')`과 비교하는 주석 추가.

---

- 원문 파일 경로: `Psychtoolbox/Psychometric/FindEpsWeibTAFC.m`
