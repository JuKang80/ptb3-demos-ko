# UniqueNoSorting — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/UniqueNoSorting
> 확인 날짜: 2027-01-01
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [UniqueNoSorting — 정렬 없이 등장 순서대로 고유 원소 추출](../../docs/PsychProbability/UniqueNoSorting.md)

---

##### > Psychtoolbox > PsychProbability

```matlab
output = UniqueNoSorting(sequence,mode)
```

`SEQUENCE`는 벡터이며, `MODE`는 출력을 정렬하지 않고 어떤 순서로 유지할지 지정합니다.

기본적으로 `unique`와 동일하지만, 고유 값들을 다음 두 가지 방식 중 하나로 반환합니다.

- "등장 순서대로(in order of appearance)" — (`MODE = 'first'`, 최초 등장 기준)
- 또는 "사라지는 순서대로(in order of disappearance)" — (`MODE = 'last'`, 마지막 등장 기준)

`MODE`의 기본값은 `'first'`입니다.

---

### 변경 이력 (History)

- `JvR 2008-05-06`

---

- 원문 파일 경로: `Psychtoolbox/PsychProbability/UniqueNoSorting.m`
