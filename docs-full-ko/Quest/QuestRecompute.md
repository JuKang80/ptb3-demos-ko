# QuestRecompute — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/QuestRecompute
> 확인 날짜: 2027-01-01
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [QuestRecompute — 매개변수·시행 이력으로 QUEST PDF 재계산](../../docs/Quest/QuestRecompute.md)

---

##### > Psychtoolbox > Quest

```matlab
q = QuestRecompute(q [, plotIt=0])
```

심리측정 함수의 매개변수를 변경한 직후에 이 함수를 호출합니다. `QuestRecompute`는 `q`에 지정된 매개변수를 사용해 심리측정 함수를 다시 계산합니다. 그런 다음 새로 계산한 심리측정 함수와 `q.intensity`, `q.response`에 기록된 이력을 바탕으로 PDF를 재계산합니다. (`q.updatePdf`가 `false`이면 `QuestRecompute`는 아무 작업도 수행하지 않습니다.)

`QuestCreate`는 구조체 `q`에 Weibull 심리측정 함수의 매개변수를 저장합니다.

```matlab
p2 = delta*gamma + (1-delta)*(1 - (1-gamma)*exp(-10.^(beta*(x - xThreshold))));
```

여기서 `x`는 역치에 상대적인 `log10` 대비를 나타냅니다. Weibull 함수 자체는 오직 `QuestRecompute`에만 나타나며, `QuestRecompute`는 `q`에 지정된 매개변수 값을 사용해 심리측정 함수를 계산하고 이를 `q`에 저장합니다. 나머지 모든 `Quest` 함수는 단순히 `q`에 저장된 심리측정 함수를 사용합니다. `QuestRecompute`는 오직 `QuestCreate`와 `QuestBetaAnalysis`(그리고 소수의 사용자 프로그램)에서만 호출됩니다. 따라서 `Foo`라는 다른 종류의 심리측정 함수를 사용하고 싶다면, `QuestCreate`, `QuestRecompute`, `QuestBetaAnalysis`를 바탕으로 자신만의 `QuestCreateFoo`, `QuestRecomputeFoo`, 그리고(필요하다면) `QuestBetaAnalysisFoo`만 작성하면 나머지 `Quest` 패키지는 수정하지 않고 그대로 사용할 수 있습니다. 코드 몇 줄만 수정하면 되므로 매우 쉽게 구현할 수 있습니다.

`dim`은 `q`의 내부 테이블이 저장할 수 있는 서로 다른 강도의 개수입니다(예: `500`). 길이가 `dim`이고 증분 크기가 `grain`인 이 벡터는 초기 추정치 `tGuess`를 중심으로 `tGuess + [-range/2:grain:range/2]`와 같이 배치됩니다. QUEST는 이 구간 밖의 강도는 사전 확률이 0이라고, 즉 역치로 불가능한 값이라고 가정합니다. `dim`을 너무 크게 잡을 때의 비용은 약간의 추가 저장 공간과 계산량뿐이며 대개 무시할 수 있는 수준입니다. 반면 `dim`을 너무 작게 잡으면 실제로 가능한 역치 값을 사전에 배제해 버리는 문제가 생깁니다. `QuestUpdate`에서 범위 초과 경고(out-of-range warnings)가 발생한다면 지정한 `range`가 너무 작다는 신호일 수 있습니다.

선택적 매개변수 `plotIt`을 `1`로 설정하면 사용 중인 심리측정 함수를 그래프로 그립니다.

---

### 관련 항목 (See also)

`QuestCreate`, `QuestUpdate`, `QuestQuantile`, `QuestMean`, `QuestMode`, `QuestSd`, `QuestSimulate`

- 원문 파일 경로: `Psychtoolbox/Quest/QuestRecompute.m`
