# PosterBatchAnalyzeTimestamps — Flip 타임스탬프 일괄 편차 분석

> 📘 원문 번역본: [PosterBatchAnalyzeTimestamps — 원문 충실 번역](../../docs-full-ko/PsychTests/PosterBatchAnalyzeTimestamps.md)

현재 작업 디렉터리 아래의 Flip 타이밍 결과 파일(`Res_flipconfig_*`)을 재귀 검색해 원시·고정밀 타임스탬프와 실측 시각(포토다이오드 또는 DataPixx) 간 편차 통계 및 산점도를 일괄 산출하는 분석 함수입니다.

## 자주 쓰는 예시

```matlab
cd('/path/to/timing_results');   % Res_flipconfig_* 파일이 있는 상위 폴더로 이동
PosterBatchAnalyzeTimestamps;    % 실행 후 대화형 입력으로 'p'(포토다이오드) 또는 'd'(DataPixx) 선택
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(인자 없음)* | 입력 인자 없이 실행하며, 내부 프롬프트에서 측정 방식(`'p'`: RTBox 포토다이오드, `'d'`: DataPixx)을 입력받음 | — |

## 주의할 점

- 함수 초반에 `keyboard` 디버그 일시정지 문이 포함되어 있어 프롬프트가 멈추면 `dbcont`로 진행해야 하며, 이어서 측정 방식 `'p'` 또는 `'d'`를 입력해야 분석이 실행됩니다.
- 모든 결과 파일의 편차를 합산해 평균·최소·최대·전체 범위·표준편차(타임스탬프 변동성)를 원시 및 고정밀 타임스탬프 각각에 대해 출력하고 샘플 산점도를 그립니다.
- Mario Kleiner의 ECVP-2010 포스터 및 박사 학위 논문 타이밍 정밀도 표 산출에 사용된 스크립트이며, 파일 위치는 `Psychtoolbox/PsychTests/PosterBatchAnalyzeTimestamps.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/PosterBatchAnalyzeTimestamps](https://psychtoolbox.org/docs/PosterBatchAnalyzeTimestamps) · 확인: 2026-12-25 · 관련: [AnalyzeTiming](AnalyzeTiming.md), [BatchAnalyzeTiming](BatchAnalyzeTiming.md), [FlipTimingWithRTBoxPhotoDiodeTest](FlipTimingWithRTBoxPhotoDiodeTest.md)</sub>
