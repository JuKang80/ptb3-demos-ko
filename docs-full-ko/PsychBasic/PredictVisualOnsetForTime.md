# PredictVisualOnsetForTime — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PredictVisualOnsetForTime
> 확인 날짜: 2026-12-30
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PredictVisualOnsetForTime — Flip 요청 시각의 실제 화면 표시 시점 예측](../../docs/PsychBasic/PredictVisualOnsetForTime.md)

---

##### > Psychtoolbox > PsychBasic

```matlab
tonset = PredictVisualOnsetForTime(window, when [, refreshinterval])
```

`Screen('Flip', window, when);`의 `'when'` 매개변수로 전달할 특정 시각 자극 시작 요청 시각 `'when'`을, "플립(flipped)"된 자극의 예상 시작 시각으로 매핑합니다.

기본적으로는 `Screen('GetFlipInterval', window);`에서 얻은 화면 주사 간격(refresh interval)이 계산에 사용되지만, 선택적 `'refreshinterval'` 인자를 제공해 이 값을 직접 지정할 수 있습니다.

이 함수는 `Screen('Flip')`이 요청된 `'when'` 시각에 정확히 자극을 표시하는 것이 아니라 모니터의 화면 주사 주기(display refresh cycle)에 자극 시작을 동기화한다는 점, 즉 `'when'`과 같거나 그 이후의 가장 가까운 수직 귀선 구간(vertical blanking interval) 시작을 기다린다는 점을 고려하여 "플립"된 자극의 실제 시작 시각을 예측합니다.

예측된 `'tonset'`은 다른 감각 양식(modalities)을 시각 자극 시작 시점에 동기화하는 데 사용할 수 있습니다. 예를 들어 사운드 드라이버 `PsychPortAudio`는 소리 시작을 시각 자극 시작에 맞추기 위해 이 시각을 소리 시작 마감 시각(onset deadline)으로 받을 수 있습니다.

물론 자극이 너무 복잡해서 `'when'` 시점까지 그리기를 끝내지 못하면 `Screen('Flip')`이 마감 시각을 놓치게 되며, 이 경우 예측값은 틀리게 됩니다.

### 예측 정확도 (Accuracy of prediction)

Intel, AMD 및 NVidia 하드웨어에서 오픈소스(FOSS) 그래픽 드라이버를 사용하는 Linux와 일부 전용 SoC에서는 정밀도가 수 마이크로초(low usecs) 범위까지 정확합니다.

빔 위치 조회(beamposition queries)를 통한 타이밍을 지원하는 다른 시스템에서는 예측 정확도가 200마이크로초(200 microseconds) 이내입니다. 빔 위치 조회를 지원하지 않는 시스템에서는 최악의 경우 예측값이 최대 1밀리초까지 어긋날 수 있습니다. 이러한 시스템에서는 수직 귀선 구간의 길이를 측정하고 보정할 수 없으므로 예측 시각이 실제보다 약간 이르게 계산됩니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychBasic/PredictVisualOnsetForTime.m`
