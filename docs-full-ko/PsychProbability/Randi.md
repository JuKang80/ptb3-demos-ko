# Randi — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Randi
> 확인 날짜: 2027-01-01
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Randi — 1부터 n 사이 무작위 정수 추출](../../docs/PsychProbability/Randi.md)

---

##### > Psychtoolbox > PsychProbability

```matlab
i=Randi(n,[dims])
```

`1:n` 범위에서 무작위 정수 표본을 반환합니다. 선택적 두 번째 인자를 사용하여 반환할 독립 표본 배열의 크기를 지정할 수 있습니다. 예를 들어 `randi(100,[3,3])`은 `1:100` 범위에서 추출한 독립 표본으로 이루어진 `3x3` 배열을 반환합니다.

`n`이 양의 정수라고 가정하며, `RAND`가 `0`이나 `1`을 절대 반환하지 않는다는 사실에 의존합니다.

`Randi(n)`은 David Brainard의 `Ranint(n)`과 유사합니다.

---

### 관련 항목 (See also)

`RAND`, `RANDN`, `RandSample`, `Sample`, `Shuffle`

- 원문 파일 경로: `Psychtoolbox/PsychProbability/Randi.m`
