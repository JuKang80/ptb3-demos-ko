# PosterBatchAnalyzeTimestamps — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PosterBatchAnalyzeTimestamps
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PosterBatchAnalyzeTimestamps — Flip 타임스탬프 일괄 편차 분석](../../docs/PsychTests/PosterBatchAnalyzeTimestamps.md)

---

##### > Psychtoolbox > PsychTests

```matlab
PosterBatchAnalyzeTimestamps
```

포토다이오드(`'p'`) 측정 또는 Datapixx(`'d'`) 측정에 기반한 유효한 고정밀 `Flip` 타임스탬프를 포함하는 모든 타이밍 테스트 결과 파일(`'Res_flipconfig_xxxx'`)을 순회합니다.

`measMethod`는 RTBox를 통한 포토다이오드 측정의 경우 `'p'`, Datapixx 측정의 경우 `'d'`여야 합니다.

일치하는 결과 파일의 재귀 검색은 현재 작업 디렉터리에서 시작하며 현재 작업 디렉터리를 포함합니다.

이 스크립트는 일치하는 각 파일을 순회하면서 수집된 모든 원시(raw) 및 고정밀 타임스탬프를 하나의 큰 타임스탬프 배열에 추가합니다. 순회가 끝나면 통합된 데이터셋에 대해 `Flip` onset 타임스탬프와 실측 타임스탬프 간의 평균, 최대, 최소 편차를 분석합니다. 전체 편차 범위와 평균으로부터의 표준 편차(즉, 타임스탬프 변동성)도 함께 계산합니다. 이 분석은 원시 타임스탬프와 고정밀 타임스탬프 모두에 대해 수행됩니다. 최종 결과가 출력되고 모든 개별 샘플의 산점도(scatterplot)가 표시됩니다.

이 스크립트는 Mario Kleiner의 ECVP-2010 포스터 *"Visual stimulus timing precision in Psychtoolbox-3: Tests, pitfalls & solutions"*의 "Stimulus timestamp precision" 결과 표 값을 계산하는 데 사용되었습니다. 동일한 데이터가 그의 박사 학위 논문의 해당 표에도 사용되었습니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychTests/PosterBatchAnalyzeTimestamps.m`
