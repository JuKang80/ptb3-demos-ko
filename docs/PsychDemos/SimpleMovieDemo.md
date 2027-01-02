# SimpleMovieDemo — 가장 단순한 동영상 재생 데모

> 📘 원문 번역본: [SimpleMovieDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/SimpleMovieDemo.md)

지정한 동영상 파일을 정확히 한 번 재생하고 종료하는 최소 구성 동영상 데모입니다.

## 자주 쓰는 예시

```matlab
SimpleMovieDemo;                              % 기본 DualDiscs.mov 동영상 1회 재생
SimpleMovieDemo('/path/to/myMovie.mov');      % 전체 경로로 지정한 동영상 1회 재생
SimpleMovieDemo('/path/to/myMovie.mov', []);  % 기본 windowrect([])로 지정해 재생
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `moviename` | 재생할 동영상 파일의 전체 경로 | 기본 `DualDiscs.mov` 동영상 재생 |
| `windowrect` | 표시 창 영역을 지정하는 선택 인자 | `[]` |

## 주의할 점

- `moviename`은 파일 시스템의 전체 경로를 포함해 전달해야 합니다.
- 가장 단순한 재생 흐름만 보여 주므로, 정확한 프레임 타이밍이나 고급 재생 제어가 필요하면 `PlayMoviesDemo` 등 다른 동영상 데모를 참고합니다.
- 파일 위치는 `Psychtoolbox/PsychDemos/MovieDemos/SimpleMovieDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/SimpleMovieDemo](https://psychtoolbox.org/docs/SimpleMovieDemo) · 확인: 2026-12-26 · 관련: [PlayMoviesDemo](PlayMoviesDemo.md), [MovieDemos](MovieDemos.md), [LoadMovieIntoTexturesDemo](LoadMovieIntoTexturesDemo.md)</sub>
