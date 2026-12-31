# Sample — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Sample
> 확인 날짜: 2027-01-01
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Sample — 벡터 또는 행렬 각 열에서 무작위 원소 1개 추출](../../docs/PsychProbability/Sample.md)

---

##### > Psychtoolbox > PsychProbability

```matlab
[Y,index] = Sample(X)
```

`X`에서 무작위 표본을 반환합니다.

- `X`가 벡터이면 `X`에서 스칼라 표본 하나를 반환하므로 `Y = X(index)`가 됩니다.
- `X`가 `m-by-n` 행렬(`m>1 && n>1`)이면 `X`의 각 열에서 표본을 하나씩 추출합니다.

```matlab
for j=1:n, Y(j)=X(index(j),j).
```

---

### 관련 항목 (See also)

`RandSample`, `Shuffle`, `SORT`, `Randi`

- 원문 파일 경로: `Psychtoolbox/PsychProbability/Sample.m`
