# PlayDualMoviesDemo — 동영상 두 개 병렬 재생 데모

> 📘 원문 번역본: [PlayDualMoviesDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/PlayDualMoviesDemo.md)

`PlayMoviesDemo`와 유사한 구조로 동영상 두 개를 병렬로 동시에 재생하는 `MovieDemos` 예제입니다. 자동 비동기 재생으로 영상과 소리를 동기화하며, 각 동영상은 끝까지 재생된 뒤 되감겨 반복 재생됩니다.

## 자주 쓰는 예시

```matlab
PlayDualMoviesDemo('*.mpg');       % 현재 폴더의 모든 .mpg 동영상 병렬 재생
PlayDualMoviesDemo('sample.mov');  % 지정한 동영상 파일 재생
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `moviename` | 재생할 동영상 파일 경로 또는 와일드카드 패턴(예: `'*.mpg'`). 현재 작업 폴더에서 일치하는 파일을 재생 | 필수 |

## 주의할 점

- 조작 키는 위·아래 방향키(일시 정지·재개 및 재생 속도 증감), 좌·우 방향키(1초 단위 이동), `Space`(목록의 다음 동영상), `Esc`(데모 종료)입니다.
- 단일 동영상 재생 및 HDR·배경 마스킹 옵션은 `PlayMoviesDemo`를 참고합니다. 파일 위치는 `Psychtoolbox/PsychDemos/MovieDemos/PlayDualMoviesDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/PlayDualMoviesDemo](https://psychtoolbox.org/docs/PlayDualMoviesDemo) · 확인: 2026-12-26 · 관련: [MovieDemos](MovieDemos.md), [PlayMoviesDemo](PlayMoviesDemo.md), [SimpleMovieDemo](SimpleMovieDemo.md), [OpenMovie](../Screen/OpenMovie.md)</sub>
