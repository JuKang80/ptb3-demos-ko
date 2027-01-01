# QuestBetaAnalysis — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/QuestBetaAnalysis
> 확인 날짜: 2027-01-01
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [QuestBetaAnalysis — QUEST 데이터에서 역치와 기울기(beta) 동시 추정](../../docs/Quest/QuestBetaAnalysis.md)

---

##### > Psychtoolbox > Quest

```matlab
betaEstimate = QuestBetaAnalysis(q, [fid]);
```

`beta`를 자유 매개변수(free parameter)로 두고 QUEST 함수를 분석합니다. `fid`가 가리키는 파일(또는 파일들)에 `alpha`(`logC` 형태)와 `beta`의 평균 추정치를 출력합니다. `gamma`는 사용자가 고정해 둔 값을 그대로 유지합니다.

`QuestRecompute`에 의한 PDF 정규화(normalization)는 전체 `q` 벡터에 걸쳐 수행되어야 하므로 비활성화되어 있습니다. 정규화 없이는 약 1000시행 부근에서 PDF가 언더플로우(underflow)되는 경향이 있습니다. 확률이 0이 되어 제외된 `beta` 값들은 출력 결과에 표시되므로 이 현상을 확인할 수 있습니다. 따라서 0-확률 경고(zero-probability warnings)를 피하려면 시행 횟수를 약 1000회 미만으로 유지해야 합니다.

---

### 관련 항목 (See also)

`Quest`

- 원문 파일 경로: `Psychtoolbox/Quest/QuestBetaAnalysis.m`
