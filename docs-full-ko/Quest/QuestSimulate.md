# QuestSimulate — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/QuestSimulate
> 확인 날짜: 2027-01-01
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [QuestSimulate — 가상 관찰자 반응 시뮬레이션](../../docs/Quest/QuestSimulate.md)

---

##### > Psychtoolbox > Quest

```matlab
response = QuestSimulate(q, intensity, tActual [, plotIt])
```

역치가 `tActual`인 관찰자에게 자극 `tTest`를 제시했을 때의 반응을 시뮬레이션합니다.

`plotIt`은 선택 인자입니다. 0이 아닌 값으로 설정하면 시뮬레이션된 `Quest` 세션이 그래프로 시각화되며, 시뮬레이션 관찰자의 심리측정 함수와 함께 `Quest`가 테스트 시행을 배치한 위치 및 관찰자의 반응이 표시됩니다. `plotIt == 1`은 이전 시행을 검은색으로, 현재 시행을 긍정 반응이면 초록색, 부정 반응이면 빨간색으로 표시합니다. `plotIt == 2`는 모든 시행을 부정 반응은 빨간색, 긍정 반응은 초록색으로 구분해 표시합니다. 기본값에서는 아무것도 그리지 않습니다.

---

### 관련 항목 (See also)

`Quest`

- 원문 파일 경로: `Psychtoolbox/Quest/QuestSimulate.m`
