# CombVec — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/CombVec
> 확인 날짜: 2026-12-31
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [CombVec — 입력 열 벡터들의 모든 조합 행렬 생성](../../docs/PsychProbability/CombVec.md)

---

##### > Psychtoolbox > PsychProbability

`CombVec`는 입력 벡터들의 가능한 모든 조합을 생성합니다.

```matlab
CombVec(A1, A2, ...)
```

임의 개수의 입력 인자를 받습니다.

- `A1`: `N1`개의 (열) 벡터로 이루어진 행렬
- `A2`: `N2`개의 (열) 벡터로 이루어진 행렬
- `...`

그리고 `N1 * N2 * ...`개의 열 벡터로 이루어진 행렬을 반환합니다. 반환 행렬의 각 열은 `A1`의 벡터에 `A2`의 벡터 등을 덧붙인 모든 가능한 조합으로 구성됩니다.

### 예시 (Example)

```matlab
a1 = [1 2];
a2 = [3 4; 3 4];
a3 = CombVec(a1, a2)
a3 =
    1     2     1     2
    3     3     4     4
    3     3     4     4
```

---

- 원문 파일 경로: `Psychtoolbox/PsychProbability/CombVec.m`
