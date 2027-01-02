# PlayInterlacedMovieDemo — 인터레이스 동영상 실시간 디인터레이스 데모

> 📘 원문 번역본: [PlayInterlacedMovieDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/PlayInterlacedMovieDemo.md)

인터레이스(interlaced) 동영상을 단순한 GLSL 디인터레이스 셰이더로 실시간 처리하며 재생하는 데모입니다. 지정한 동영상 파일을 한 번 끝까지 재생한 뒤 자동으로 종료합니다.

## 자주 쓰는 예시

```matlab
PlayInterlacedMovieDemo('interlaced_clip.mpg');  % 인터레이스 동영상을 실시간 디인터레이스하며 1회 재생
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `moviename` | 재생할 인터레이스 동영상 파일 경로 | 필수 |

## 주의할 점

- 실시간 디인터레이스에 GLSL 셰이더를 사용하므로 프래그먼트 셰이더 지원 GPU(NVIDIA GeForce FX 5200 이상, ATI Radeon 9600 이상, 또는 Intel GMA 950 이상)가 필요합니다.
- 일반 동영상 재생 예제는 `SimpleMovieDemo`와 `PlayMoviesDemo`를 참고하며, 파일 위치는 `Psychtoolbox/PsychDemos/MovieDemos/PlayInterlacedMovieDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/PlayInterlacedMovieDemo](https://psychtoolbox.org/docs/PlayInterlacedMovieDemo) · 확인: 2026-12-26 · 관련: [MovieDemos](MovieDemos.md), [SimpleMovieDemo](SimpleMovieDemo.md), [PlayMoviesDemo](PlayMoviesDemo.md), [OpenMovie](../Screen/OpenMovie.md)</sub>
