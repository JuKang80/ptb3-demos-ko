# PlayMoviesWithoutGapDemo1 — 비동기 사전 로딩 무끊김 동영상 연속 재생 1

> 📘 원문 번역본: [PlayMoviesWithoutGapDemo1 — 원문 충실 번역](../../docs-full-ko/PsychDemos/PlayMoviesWithoutGapDemo1.md)

여러 동영상을 차례로 연속 재생하면서 동영상 간 전환 공백을 최소화하는 데모입니다. 현재 동영상(`i`)을 재생하는 동안 다음 동영상(`i+1`)을 백그라운드에서 비동기 사전 로딩해 전환 지연을 줄이며, `Esc` 키로 종료합니다.

## 자주 쓰는 예시

```matlab
PlayMoviesWithoutGapDemo1('*.mpg');  % 현재 폴더의 .mpg 동영상들을 백그라운드 사전 로딩으로 연속 재생
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `moviename` | 연속 재생할 동영상 파일 경로 또는 와일드카드 패턴(예: `'*.mpg'`) | 필수 |

## 주의할 점

- 해상도·코덱·프레임률이 서로 다른 임의의 동영상 목록을 유연하게 다룰 수 있지만, 동영상 사이에 아주 짧은 간격이 생길 가능성이 있습니다.
- 모든 동영상의 해상도·색 형식·종횡비·프레임률이 완전히 같다면 더 효율적이고 끊김이 없는 `PlayMoviesWithoutGapDemo2`를 사용합니다. 파일 위치는 `Psychtoolbox/PsychDemos/MovieDemos/PlayMoviesWithoutGapDemo1.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/PlayMoviesWithoutGapDemo1](https://psychtoolbox.org/docs/PlayMoviesWithoutGapDemo1) · 확인: 2026-12-26 · 관련: [MovieDemos](MovieDemos.md), [PlayMoviesWithoutGapDemo2](PlayMoviesWithoutGapDemo2.md), [PlayMoviesDemo](PlayMoviesDemo.md), [OpenMovie](../Screen/OpenMovie.md)</sub>
