# BatchAnalyzeTiming — Flip 타이밍 로그 일괄 분석

> 📘 원문 번역본: [BatchAnalyzeTiming — 원문 충실 번역](../../docs-full-ko/PsychTests/BatchAnalyzeTiming.md)

지정한 폴더 아래의 `FlipTimingWithRTBoxPhotoDiodeTest` 타이밍 로그 파일들을 한꺼번에 찾아 일괄 분석하는 `AnalyzeTiming`의 배치 버전입니다.

## 자주 쓰는 예시

```matlab
BatchAnalyzeTiming;                  % 현재 작업 폴더(pwd) 아래 타이밍 로그 일괄 분석
BatchAnalyzeTiming('./timing_logs'); % 지정한 폴더 트리 아래 로그 일괄 분석
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `sdir` | 타이밍 결과 파일(`Res_flip*`)을 탐색할 루트 폴더 경로 | 현재 작업 폴더(`pwd`) |

## 주의할 점

- 지정한 폴더 트리에서 `Res_flip` 이름 패턴에 맞는 결과 파일을 순회하며 요약 통계를 집계합니다.
- 단일 로그 파일만 자세히 분석할 때는 `AnalyzeTiming`을 사용합니다. 파일 위치는 `Psychtoolbox/PsychTests/BatchAnalyzeTiming.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/BatchAnalyzeTiming](https://psychtoolbox.org/docs/BatchAnalyzeTiming) (단독 페이지 MissingDocs·PsychTests 목록 기준) · 확인: 2026-12-25 · 관련: [AnalyzeTiming](AnalyzeTiming.md), [FlipTimingWithRTBoxPhotoDiodeTest](FlipTimingWithRTBoxPhotoDiodeTest.md), [Flip](../Screen/Flip.md)</sub>
