# QuestDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/QuestDemo
> 확인 날짜: 2027-01-01
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [QuestDemo — QUEST 베이지안 적응형 역치 추정 입문 데모](../../docs/Quest/QuestDemo.md)

---

##### > Psychtoolbox > Quest

`QuestDemo.m`

정신물리학(psychophysics)이 심리학에 기여한 가장 큰 업적 가운데 하나는 역치(threshold), 즉 관찰자로부터 기준 수준의 반응을 이끌어 내는 데 필요한 신호 강도를 측정한다는 개념입니다(Pelli & Farell, 1994; Farell & Pelli, 1999). Watson과 Pelli(1983)는 역치를 추정하기 위한 최대우도(maximum likelihood) 절차인 QUEST를 제안했습니다. Psychtoolbox의 `Quest` 도구상자는 원래의 QUEST 함수 전체와 여러 추가 함수를 구현한 MATLAB 함수 모음입니다. 관찰자를 테스트하고 역치를 추정하기 위한 베이지안(Bayesian) 도구상자라고 생각하면 됩니다. 이 QUEST 도구상자는 독립적으로 동작하며 MATLAB 5 이상이 설치된 모든 컴퓨터에서 실행됩니다.

```matlab
web https://psychtoolbox.org/
web http://psych.nyu.edu/pelli/software.html#quest
```

아래 코드에서 다섯 줄의 주석을 해제하거나 주석 처리함으로써, 이 파일 하나로 역치 측정을 위한 세 가지 QUEST 관련 절차를 구현할 수 있습니다.

- `QuestMode`: Watson & Pelli(1983)의 원래 알고리즘에서는 각 시행을 사후 PDF(posterior pdf)의 최빈값(MODE)에서 수행합니다. 최종 추정치는 사후 PDF에서 사전 PDF(prior pdf)를 나눈 뒤 구한 최빈값인 최대우도 추정치입니다. (이후 경험을 통해 사전 확률을 나누지 않고 처음부터 끝까지 단순히 사후 PDF의 최빈값을 사용하는 편이 더 낫다는 점이 밝혀졌습니다.)
- `QuestMean`: King-Smith 등(1994)의 개선된 알고리즘에서는 각 시행과 최종 추정치 모두 사후 PDF의 평균(MEAN)을 사용합니다.
- `QuestQuantile` & `QuestMean`: Pelli(1987)의 이상적 알고리즘에서는 각 시행을 최적 분위수(QUANTILE)에서 수행하고, 최종 추정치는 사후 PDF의 평균(MEAN)을 사용합니다.

먼저 `QuestCreate`를 호출해 역치에 대한 사전 지식(초기 추정치와 그에 따른 표준편차)을 `Quest`에 알려 주는 것으로 시작합니다. 그다음 보통 40회 정도의 시행을 수행합니다. 각 시행마다 `Quest`에 테스트 강도 추천을 요청합니다. 그런 뒤 반드시 `Quest`가 추천한 값이 아니더라도 어떤 강도에서 관찰자를 실제로 테스트하고, `QuestUpdate`를 호출해 실제로 사용한 강도와 관찰자의 정답 여부를 `Quest`에 보고합니다. `Quest`는 이 정보를 보통 `q`라고 부르는 `Quest` 구조체에 저장합니다. 이 주기를 매 시행마다 반복합니다. 마지막으로 실험이 끝나면 `Quest`에 최종 역치 추정치(보통 사후 PDF의 평균과 표준편차)를 요청합니다.

`Quest`는 구조체 `q`에 데이터를 정리하고 통계 분석을 수행해 주는 친절한 조언자일 뿐, 명령을 내리는 존재가 아니라는 점을 이해하는 것이 중요합니다. 주도권은 여전히 사용자에게 있습니다. 매 시행마다 `QuestMode`, `QuestMean`, 또는 `QuestQuantile`을 호출해 다음 시행에 가장 적합한 강도를 제안받습니다. 이 제안을 참고하되, 실제 실험에서는 장비와 실험의 한계를 고려해 다음 시행의 강도를 직접 결정해야 합니다. 보통 최대값과 최소값을 제한하게 되며, 장비에 따라 특정 이산 값만 사용할 수 있거나 같은 값을 반복하지 않아야 할 이유가 있을 수도 있습니다. 대개는 `Quest`가 추천한 값에 가장 가까운 사용 가능한 강도를 선택합니다. 자극 생성 과정이 복잡해 실제로 제시한 뒤에야 정확한 자극 강도를 알 수 있는 경우도 있습니다. 시행을 완료한 뒤에는 실제 테스트한 강도와 관찰자 반응이라는 새로운 데이터를 보고해 `Quest`가 구조체 `q`의 데이터베이스에 추가하도록 요청합니다.

`Quest`를 사용하려면 `beta`의 추정값을 제공해야 합니다. `beta`는 Weibull 함수의 기울기(가파른 정도)를 제어합니다. 많은 시각 연구에서는 자극의 가시성을 제어하기 위해 Michelson 대비(contrast)를 사용합니다. 대비의 함수로 나타낸 2AFC 탐지 과제의 심리측정 함수는 놀라울 정도로 다양한 표적과 조건에서 `beta`가 대략 3이라는 사실이 알려져 있습니다(Nachmias, 1981). 다만 자신의 실험 조건에 맞춰 `beta`를 직접 추정하고 싶을 수도 있습니다. 이를 위해 `QuestBetaAnalysis`가 제공되지만, 제한적인 선택 기능으로 생각하시기 바랍니다. 이 함수는 역치와 `beta` 두 개의 자유 매개변수만 허용합니다. 심리측정 데이터에 Weibull 함수를 적합할 때 더 많은 자유도를 허용하려면 범용 최대우도 적합 프로그램을 사용하는 편이 나을 수 있습니다. 그러나 그렇게 분석을 마치고 나면 결국 역치를 제외한 모든 매개변수를 고정값으로 정하고 역치 추정에 `Quest`를 사용하게 될 가능성이 높습니다.

역치를 추정하기 위해 수집한 데이터는 보통 `beta`를 추정하는 데는 적합하지 않다는 점에 유의해야 합니다. 심리측정 함수는 평평한 바닥, 상승 구간, 평평한 천장으로 이루어진 S자형(sigmoidal) 곡선입니다. 역치를 추정하려면 모든 시행이 대략 상승 구간 중 가장 가파른 부분 부근에 모이는 것이 좋습니다. 반면 상승 구간의 가파른 정도인 `beta`를 추정하려면 대부분의 시행이 상승이 시작되는 지점과 끝나는 지점의 모서리(corners)에 위치해야 합니다. 이를 달성하는 일반적인 방법은 먼저 역치를 추정한 뒤, 상승 구간 전체에 걸치도록 선택한 여러 강도에서 각각 많은 횟수의 시행(예: 100회)을 수집하는 것입니다. 이렇게 얻은 데이터를 그래프로 그리면 깔끔한 심리측정 함수 곡선을 얻을 수 있으며, 이를 `QuestBetaAnalysis`에 입력해 역치와 `beta`를 추정할 수 있습니다.

### 참고 문헌 (References)

- Farell, B., & Pelli, D. G. (1999). Psychophysical methods, or how to measure threshold, and why. In J. G. Robson & R. H. S. Carpenter (Eds.), *A Practical Guide to Vision Research* (pp. 129-136). New York: Oxford University Press.
- King-Smith, P. E., Grigsby, S. S., Vingrys, A. J., Benes, S. C., and Supowit, A. (1994) Efficient and unbiased modifications of the QUEST threshold method: theory, simulations, experimental evaluation and practical implementation. *Vision Res*, 34 (7), 885-912.
- Nachmias, J. (1981). On the psychometric function for contrast detection. *Vision Res*, 21(2), 215-223.
- Pelli, D. G. (1987) The ideal psychometric procedure. *Investigative Ophthalmology & Visual Science*, 28 (Suppl), 366.
- Pelli, D. G., & Farell, B. (1994). Psychophysical methods. In M. Bass, E. W. Van Stryland, D. R. Williams & W. L. Wolfe (Eds.), *Handbook of Optics*, 2nd ed. (Vol. I, pp. 29.21-29.13). New York: McGraw-Hill.
- Watson, A. B. and Pelli, D. G. (1983) QUEST: a Bayesian adaptive psychometric method. *Percept Psychophys*, 33 (2), 113-20.

저자가 작성한 모든 논문은 아래 웹사이트에서 PDF 파일로 내려받을 수 있습니다.

```matlab
web http://psych.nyu.edu/pelli/
```

`help Quest`를 실행해 보세요.

---

- 원문 파일 경로: `Psychtoolbox/Quest/QuestDemo.m`
