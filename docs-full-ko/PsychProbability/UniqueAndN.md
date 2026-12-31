# UniqueAndN — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/UniqueAndN
> 확인 날짜: 2027-01-01
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [UniqueAndN — 정렬된 고유 원소와 출현 횟수 집계](../../docs/PsychProbability/UniqueAndN.md)

---

##### > Psychtoolbox > PsychProbability

```matlab
[uniques,n] = UniqueAndN(input,[operateByRow=false])
```

`input`의 정렬된 고유 원소와 각 항목이 출현한 횟수를 반환합니다. 선택적으로 고유 원소 대신 고유한 행(`operateByRow=true`)을 기준으로 동일한 작업을 수행할 수 있습니다.

---

### 변경 이력 (History)

- `DN 2008`: 최초 작성.
- `DN 2017`: `byRow` 옵션 추가.

---

- 원문 파일 경로: `Psychtoolbox/PsychProbability/UniqueAndN.m`
