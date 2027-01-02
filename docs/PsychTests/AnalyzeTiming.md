# AnalyzeTiming — Flip 타이밍 로그 분석

> 📘 원문 번역본: [AnalyzeTiming — 원문 충실 번역](../../docs-full-ko/PsychTests/AnalyzeTiming.md)

`FlipTimingWithRTBoxPhotoDiodeTest`가 저장한 타이밍 측정 결과 파일(`.mat`)을 불러와 `Flip` 오차와 프레임 누락을 분석하고 그래프로 표시하는 함수입니다.

## 자주 쓰는 예시

```matlab
resultFile = 'Res_flip_result.mat';
AnalyzeTiming(resultFile);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `fname` | `FlipTimingWithRTBoxPhotoDiodeTest`로 생성한 결과 `.mat` 파일 경로 | 생략 불가 |

## 주의할 점

- 결과 `.mat` 파일 안에 `res` 구조체가 포함되어 있어야 하며, 분석 결과는 `res`, `deltas`, `vdeltas` 등 전역 변수와 여러 그림 창으로 출력됩니다.
- 폴더 안의 여러 타이밍 로그를 한꺼번에 집계할 때는 `BatchAnalyzeTiming`을 사용합니다. 파일 위치는 `Psychtoolbox/PsychTests/AnalyzeTiming.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/AnalyzeTiming](https://psychtoolbox.org/docs/AnalyzeTiming) (단독 페이지 MissingDocs·PsychTests 목록 기준) · 확인: 2026-12-25 · 관련: [BatchAnalyzeTiming](BatchAnalyzeTiming.md), [FlipTimingWithRTBoxPhotoDiodeTest](FlipTimingWithRTBoxPhotoDiodeTest.md), [Flip](../Screen/Flip.md)</sub>
