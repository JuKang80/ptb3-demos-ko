# MovieDemos — GStreamer 동영상 재생 데모 모음

> 📘 원문 번역본: [MovieDemos — 원문 충실 번역](../../docs-full-ko/PsychDemos/MovieDemos.md)

GStreamer 기반 동영상 재생 함수 사용법을 보여 주는 `PsychDemos` 하위 폴더 개요(`Contents.m`)입니다. 직접 호출하는 함수가 아니라 단순 재생, 이중 동영상, 디인터레이스, 무끊김 전환, 영상 내 사건 반응시간 측정, 텍스처 사전 로딩 등 8개 데모를 안내합니다.

## 자주 쓰는 예시

```matlab
help MovieDemos;  % 수록된 동영상 재생 데모 목록 확인
SimpleMovieDemo;  % 가장 단순한 동영상 재생 데모 실행
PlayMoviesDemo;   % 소리가 포함된 단일 동영상 재생 데모 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(함수 아님)* | 동영상 재생 데모 `.m` 파일이 들어 있는 폴더 개요(`Contents.m`)로 직접 호출하는 함수가 아님 | — |

## 주의할 점

- 수록 데모는 `SimpleMovieDemo`(최소 재생), `PlayMoviesDemo`(소리 포함 단일 재생), `PlayDualMoviesDemo`(2개 병렬 재생), `PlayInterlacedMovieDemo`(GLSL 실시간 디인터레이스), `PlayMoviesWithoutGapDemo1`/`PlayMoviesWithoutGapDemo2`(백그라운드 사전 열기를 통한 무끊김 전환, `Demo2`는 GStreamer 전용 최적화), `DetectionRTInVideoDemo`(영상 내 사건 탐지 반응시간 측정), `LoadMovieIntoTexturesDemo`(임의 속도·순서 재생용 텍스처 스택 사전 로딩)입니다.
- 동영상 재생 기능은 GStreamer 백엔드에 의존하며, 상세 사용법은 대응하는 `Screen` 하위 명령(`OpenMovie` 등)의 도움말을 참고합니다. 파일 위치는 `Psychtoolbox/PsychDemos/MovieDemos/Contents.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/MovieDemos](https://psychtoolbox.org/docs/MovieDemos) · 확인: 2026-12-26 · 관련: [SimpleMovieDemo](SimpleMovieDemo.md), [PlayMoviesDemo](PlayMoviesDemo.md), [PlayDualMoviesDemo](PlayDualMoviesDemo.md), [PlayInterlacedMovieDemo](PlayInterlacedMovieDemo.md), [PlayMoviesWithoutGapDemo1](PlayMoviesWithoutGapDemo1.md), [PlayMoviesWithoutGapDemo2](PlayMoviesWithoutGapDemo2.md), [DetectionRTInVideoDemo](DetectionRTInVideoDemo.md), [LoadMovieIntoTexturesDemo](LoadMovieIntoTexturesDemo.md), [OpenMovie](../Screen/OpenMovie.md)</sub>
