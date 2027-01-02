# PlayMoviesWithoutGapDemo2 — 단일 객체 무끊김 동영상 연속 재생 2

> 📘 원문 번역본: [PlayMoviesWithoutGapDemo2 — 원문 충실 번역](../../docs-full-ko/PsychDemos/PlayMoviesWithoutGapDemo2.md)

단 하나의 `movie` 객체와 백그라운드 비동기 사전 로딩을 사용해 여러 동영상을 유의미한 지연 없이 매끄럽게 연속 재생하는 고급 데모입니다. 와일드카드 패턴에 일치하는 동영상을 차례로 재생하며 `Esc` 키로 종료합니다.

## 자주 쓰는 예시

```matlab
PlayMoviesWithoutGapDemo2('*.mpg');  % 동일 규격의 .mpg 동영상들을 지연 없이 연속 재생
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `moviename` | 연속 재생할 동영상 파일 경로 또는 와일드카드 패턴(예: `'*.mpg'`) | 필수 |

## 주의할 점

- **엄격한 동영상 규격 일치 필수**: 모든 동영상의 **이미지 크기(해상도), 색 깊이·형식, 종횡비, 재생 프레임률이 정확히 같아야 하며** 파일 이름·내용·길이만 다를 수 있습니다. 이 조건이 어긋나면 오동작하거나 MATLAB/Octave가 심각하게 충돌할 수 있습니다.
- 형식이 다른 동영상을 연속 재생해야 한다면 유연한 `PlayMoviesWithoutGapDemo1`을 사용합니다. 파일 위치는 `Psychtoolbox/PsychDemos/MovieDemos/PlayMoviesWithoutGapDemo2.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/PlayMoviesWithoutGapDemo2](https://psychtoolbox.org/docs/PlayMoviesWithoutGapDemo2) · 확인: 2026-12-26 · 관련: [MovieDemos](MovieDemos.md), [PlayMoviesWithoutGapDemo1](PlayMoviesWithoutGapDemo1.md), [PlayMoviesDemo](PlayMoviesDemo.md), [OpenMovie](../Screen/OpenMovie.md)</sub>
