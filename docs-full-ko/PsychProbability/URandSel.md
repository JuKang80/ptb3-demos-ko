# URandSel — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/URandSel
> 확인 날짜: 2027-01-01
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [URandSel — 배열에서 비복원 추출로 무작위 선택](../../docs/PsychProbability/URandSel.md)

---

##### > Psychtoolbox > PsychProbability

```matlab
sel = RandSel(in,n)
```

(원문 문법 행에는 `RandSel`로 표기되어 있으며, 실제 함수명은 `URandSel`입니다.)

- `N`이 스칼라인 경우: 집합 `IN`에서 `N`개의 원소를 무작위로 선택하며, `IN`의 각 원소는 최대 한 번만 선택됩니다(비복원 추출). 출력 크기는 `1xN`입니다.
- `N`이 벡터인 경우: 집합 `IN`에서 `prod(N)`개의 원소를 비복원 추출로 무작위 선택합니다. `N`은 출력의 형태를 지정하며, 예를 들어 `N=[10 10 5]`이면 `SEL`은 `10x10x5` 행렬이 됩니다.

`IN`은 어떤 자료형(datatype)이든 될 수 있으며, 임의의 차원 수와 원소 개수를 가질 수 있습니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychProbability/URandSel.m`
