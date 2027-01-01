# QuestCreate — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/QuestCreate
> 확인 날짜: 2027-01-01
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [QuestCreate — QUEST 적응형 역치 측정 구조체 초기화](../../docs/Quest/QuestCreate.md)

---

##### > Psychtoolbox > Quest

```matlab
q = QuestCreate(tGuess, tGuessSd, pThreshold, beta, delta, gamma, [grain], [range], [plotIt])
```

역치(threshold)를 측정하는 데 필요한 모든 정보를 담은 구조체 `q`를 생성합니다. 역치 `t`는 추상적인 "강도(intensity)" 척도에서 측정되며, 보통 `log10` 대비(contrast)에 해당합니다.

`QuestCreate`는 구조체 `q`에 Weibull 심리측정 함수(psychometric function)의 매개변수를 저장합니다.

```matlab
p2 = delta*gamma + (1-delta)*(1 - (1-gamma)*exp(-10.^(beta*(x - xThreshold))));
```

여기서 `x`는 역치에 상대적인 `log10` 대비를 나타냅니다. Weibull 함수 자체는 오직 `QuestRecompute`에만 나타나며, `QuestRecompute`는 `q`에 지정된 매개변수 값을 사용해 심리측정 함수를 계산하고 이를 `q`에 저장합니다. 나머지 모든 `Quest` 함수는 단순히 `q`에 저장된 심리측정 함수를 사용합니다. `QuestRecompute`는 오직 `QuestCreate`와 `QuestBetaAnalysis`(그리고 소수의 사용자 프로그램)에서만 호출됩니다. 따라서 `Foo`라는 다른 종류의 심리측정 함수를 사용하고 싶다면, `QuestCreate`, `QuestRecompute`, `QuestBetaAnalysis`를 바탕으로 자신만의 `QuestCreateFoo`, `QuestRecomputeFoo`, 그리고(필요하다면) `QuestBetaAnalysisFoo`만 작성하면 나머지 `Quest` 패키지는 수정하지 않고 그대로 사용할 수 있습니다. 코드 몇 줄만 수정하면 되므로 매우 쉽게 구현할 수 있습니다.

여러 `Quest` 사용자가 Psychtoolbox 포럼에서 실제 테스트 범위를 어떻게 제한해야 하는지 질문해 왔습니다. 그러나 `tGuessSd`와 `range`는 그런 용도가 아니며, 충분히 크게 설정해야 합니다. 예를 들어 강도가 로그 대비(log contrast)를 나타낼 때 필자는 보통 `tGuessSd=3`, `range=5`로 설정합니다. 필요하다면 범위 제한은 `Quest` 외부에서 직접 적용해야 합니다. 여기 `QuestCreate`에서는 `Quest`에게 사전 신념(prior beliefs)을 알려주는 것이므로, 열린 자세로 가능한 역치 값의 범위를 넉넉하게 크게 제공해야 합니다. 이후 각 시행에서 `Quest`에게 테스트 강도를 제안해 달라고 요청하게 됩니다. 이때 `Quest`가 반환하는 값은 말 그대로 요청한 "제안(suggestion)"일 뿐이라는 점을 이해하는 것이 중요합니다. 그 제안과 실제 실험의 제약(예: 구현 가능한 최대·최소 대비, 대비의 양자화 등)을 모두 고려해 원하는 강도로 테스트하면 됩니다. 시행을 마친 뒤에는 실제로 사용한 대비와 관찰자의 반응을 `QuestUpdate`에 전달해 새로운 데이터를 데이터베이스에 추가합니다. 화면에 표시할 수 있는 한계에 맞춰 `tGuessSd`나 `range`를 제한하지 마세요. 실제 역치가 표시 가능한 대비 범위 밖에 있을 가능성을 열어 두고 `Quest`가 모든 가능성을 고려하도록 해야 합니다.

`tGuessSd`를 항상 넉넉하게 주라는 위 조언에는 한 가지 예외가 있습니다. 때로는 역치를 측정하는 기존 `Quest` 기반 프로그램이 이미 잘 동작하고 있는데, 특정 강도에서의 정답률(proportion correct)을 측정해야 할 때가 있습니다. 새 프로그램을 작성하거나 기존 코드를 수정하는 대신, `tGuessSd`를 사실상 0에 가까운 값(예: `0.001`)으로 줄이는 편이 훨씬 간편한 경우가 많습니다. 이렇게 하면 모든 역치 추정치가 사실상 `tGuess`와 동일하게 제한되므로, 해당 강도에서 원하는 만큼 시행을 반복하기 쉬워집니다. 물론 이 경우 `Quest`의 최종 역치 추정치는 역치가 초기 추정치 `tGuess`와 같다는 가정을 그대로 되풀이하는 것뿐이므로 무시해야 합니다. 여기서 관심 있는 값은 최종 정답률이며, 실험이 끝난 뒤 `QuestTrials`를 호출하거나 `fprintf` 문을 추가해 이를 출력합니다.

### 매개변수 설명

- `tGuess`: 사전 역치 추정치입니다.
- `tGuessSd`: 해당 추정치에 부여하는 표준편차입니다. 넉넉하게 설정합니다.
- `pThreshold`: `response==1`일 확률로 표현한 역치 기준입니다. 역치(즉, 내부 테이블의 중간점)가 `pThreshold`를 산출하도록 심리측정 함수에 강도 오프셋이 적용됩니다.
- `beta`, `delta`, `gamma`: Weibull 심리측정 함수의 매개변수입니다.
- `beta`: 심리측정 함수의 기울기(가파른 정도)를 제어합니다. 일반적으로 `3.5`를 사용합니다.
- `delta`: 관찰자가 무작위로(눈감고) 누르는 시행의 비율입니다. 일반적으로 `0.01`을 사용합니다.
- `gamma`: `intensity==-inf`일 때 반응 `1`이 생성되는 시행의 비율입니다.
- `grain`: 내부 테이블의 양자화(단계 크기)입니다. 예: `0.01`.
- `range`: 내부 테이블이 저장할 수 있는 최대 강도와 최소 강도 사이의 차이입니다. 예: `5`. 이 구간은 초기 추정치 `tGuess`를 중심으로 `tGuess + (-range/2:grain:range/2)`와 같이 구성됩니다. `range`는 여기서 `dim`을 결정하기 위해 일시적으로만 사용되며, QUEST 구조체에는 `dim`이 저장됩니다. `dim`은 내부 테이블이 저장할 수 있는 서로 다른 강도의 개수입니다(예: `500`). QUEST는 이 구간 밖의 강도는 사전 확률이 0이라고, 즉 역치로 불가능한 값이라고 가정합니다. `range`를 너무 크게 잡을 때의 비용은 약간의 추가 저장 공간과 계산량뿐이며 대개 무시할 수 있는 수준입니다. 반면 `range`를 너무 작게 잡으면 실제로 가능한 역치 값을 사전에 배제해 버리는 문제가 생깁니다. `QuestUpdate`에서 범위 초과 경고(out-of-range warnings)가 발생한다면 지정한 `range`가 너무 작다는 신호일 수 있습니다.

---

### 관련 항목 (See also)

`Quest`

- 원문 파일 경로: `Psychtoolbox/Quest/QuestCreate.m`
