# PlayMoviesWithoutGapDemo2 — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PlayMoviesWithoutGapDemo2
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PlayMoviesWithoutGapDemo2 — 단일 객체 무끊김 동영상 연속 재생 2](../../docs/PsychDemos/PlayMoviesWithoutGapDemo2.md)

---

##### > Psychtoolbox > PsychDemos > MovieDemos

```matlab
PlayMoviesWithoutGapDemo2(moviename)
```

이 데모는 유효한 동영상 파일 이름 패턴(예: `moviename='*.mpg'`)을 입력받아, 현재 작업 디렉터리에서 해당 패턴과 일치하는 모든 동영상을 재생합니다. 예를 들어 `'*.mpg'` 패턴은 현재 디렉터리의 모든 MPEG 파일을 재생합니다.

`ESC`를 누르면 데모가 종료됩니다.

동영상들은 차례로 이어서 재생됩니다. 비동기 로딩(asynchronous loading)을 통해 동영상 `i`의 끝과 동영상 `i+1`의 시작 사이에서 인지되는 간격(gap)을 최소화하려고 시도합니다. 즉, 동영상 `i`가 재생되는 동안 Psychtoolbox에 다음 동영상 `i+1`을 백그라운드에서 불러오도록 요청하여 동영상 `i+1`의 시작 지연을 최소화합니다.

이 방식은 여러 동영상 파일을 연속으로 끊김 없이 재생하기 위해 단 하나의 `'movie'` 객체만 사용합니다. 장점은 사용이 단순하고, 동영상들이 눈에 띄는 지연 없이 연달아 재생된다는 점에서 최상의 품질을 제공한다는 것입니다. 단점은 유연성이 떨어진다는 점입니다. 이 방식은 모든 동영상이 이미지 크기, 색 깊이 및 형식, 종횡비(aspect ratio), 재생 프레임 속도가 완전히 동일할 때만 동작합니다. 파일 이름, 내용, 길이만 다를 수 있습니다. 그 밖의 차이가 있으면 오동작하거나 심지어 MATLAB이나 Octave가 강제 종료(hard crashes)될 수 있습니다!

서로 다른 형식의 동영상을 처리할 수 있는 더 유연한 방식이 필요하다면 `PlayMoviesWithoutGapDemo1`의 방식을 사용하십시오. 그 방식은 임의의 동영상을 처리할 수 있으며, 단점은 동영상 사이에 작은 간격이 생길 가능성이 더 높다는 점입니다.

### 변경 이력 (History)

- `14.03.2012 mk`: `PlayMoviesWithoutGapDemo1`에서 파생하여 작성.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/MovieDemos/PlayMoviesWithoutGapDemo2.m`
