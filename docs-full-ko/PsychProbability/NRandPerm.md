# NRandPerm — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/NRandPerm
> 확인 날짜: 2026-12-31
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [NRandPerm — 1부터 n 중 중복 없이 nret개 무작위 추출](../../docs/PsychProbability/NRandPerm.md)

---

##### > Psychtoolbox > PsychProbability

`NRandPerm`은 무작위 순열(random permutation)을 생성합니다.

```matlab
NRandPerm(n, nret)
```

`NRandPerm(n, nret)`은 `1`부터 `n`까지의 정수로 이루어진 무작위 순열 중 `nret`개의 원소를 반환합니다. 즉, `NRandPerm`은 `1`부터 `n`까지의 정수 중에서 중복 없이 무작위로 선택한 결과를 반환합니다.

예를 들어 `NRandPerm(6, 4)`는 `[2 4 5 6]`과 같은 결과를 반환할 수 있습니다.

`NRandPerm`은 `RAND`를 호출하므로 `RAND`의 상태(state)가 변경된다는 점에 유의합니다.

---

### 관련 항목 (See also)

`PERMUTE`, `RANDPERM`

- 원문 파일 경로: `Psychtoolbox/PsychProbability/NRandPerm.m`
