# QuestQuantile — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/QuestQuantile
> 확인 날짜: 2027-01-01
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [QuestQuantile — 다음 시행 최적 강도 및 사후 분포 분위수 계산](../../docs/Quest/QuestQuantile.md)

---

##### > Psychtoolbox > Quest

```matlab
intensity = QuestQuantile(q, [quantileOrder])
```

구조체 `q`에 담긴 PDF의 분위수(quantile)를 구합니다. 원하는 `quantileOrder`를 지정할 수 있습니다(예: 중앙값은 `0.5`, 90% 신뢰구간을 구하려면 `0.05`와 `0.95`로 두 번 호출). `quantileOrder` 인자를 생략하면 구조체 `q`에 저장된 값을 사용합니다. `QuestCreate`는 `QuestRecompute`를 사용해 최적의 `quantileOrder`를 계산해 구조체 `q`에 저장하며, 이 `quantileOrder`는 다음 시행에서 정보량이 가장 큰 강도에 해당하는 분위수를 반환합니다.

이 방법은 학술대회에서 발표되었으나 별도로 출판되지는 않은 연구에 기반합니다: Pelli, D. G. (1987). The ideal psychometric procedure. *Investigative Ophthalmology & Visual Science*, 28(Suppl), 366.

---

### 관련 항목 (See also)

`Quest`

- 원문 파일 경로: `Psychtoolbox/Quest/QuestQuantile.m`
