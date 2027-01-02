# PlayMoviesWithoutGapDemo1 — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PlayMoviesWithoutGapDemo1
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PlayMoviesWithoutGapDemo1 — 비동기 사전 로딩 무끊김 동영상 연속 재생 1](../../docs/PsychDemos/PlayMoviesWithoutGapDemo1.md)

---

##### > Psychtoolbox > PsychDemos > MovieDemos

```matlab
PlayMoviesWithoutGapDemo1(moviename)
```

이 데모는 유효한 동영상 파일 이름 패턴(예: `moviename='*.mpg'`)을 입력받아, 현재 작업 디렉터리에서 해당 패턴과 일치하는 모든 동영상을 재생합니다. 예를 들어 `'*.mpg'` 패턴은 현재 디렉터리의 모든 MPEG 파일을 재생합니다.

`ESC`를 누르면 데모가 종료됩니다.

동영상들은 차례로 이어서 재생됩니다. 비동기 로딩(asynchronous loading)을 통해 동영상 `i`의 끝과 동영상 `i+1`의 시작 사이에서 인지되는 간격(gap)을 최소화하려고 시도합니다. 즉, 동영상 `i`가 재생되는 동안 Psychtoolbox에 다음 동영상 `i+1`을 백그라운드에서 불러오도록 요청하여 동영상 `i+1`의 시작 지연을 최소화합니다.

모든 동영상이 해당 데모에 명시된 제약 조건을 충족할 경우 사용할 수 있는, 더 효율적이고 한층 더 "끊김 없는(gapless)" 해법은 `PlayMoviesWithoutGapDemo2`를 참고하십시오.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/MovieDemos/PlayMoviesWithoutGapDemo1.m`
