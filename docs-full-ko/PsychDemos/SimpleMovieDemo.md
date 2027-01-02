# SimpleMovieDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/SimpleMovieDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [SimpleMovieDemo — 가장 단순한 동영상 재생 데모](../../docs/PsychDemos/SimpleMovieDemo.md)

---

##### > Psychtoolbox > PsychDemos > MovieDemos

동영상을 재생하는 가장 단순한 데모입니다.

```matlab
SimpleMovieDemo(moviename [, windowrect=[]]);
```

이 최소 구성(bare-bones) 데모는 전체 파일 시스템 경로를 포함해 이름을 지정한 단일 동영상을 정확히 한 번 재생한 뒤 종료합니다. 이는 동영상을 재생하는 가장 최소한의 방법입니다. 더 복잡한 데모는 `PlayMoviesDemo`를 참고하십시오. 나머지 데모들은 정확한 타이밍 제어 등 더 고급 개념을 보여 줍니다.

`'moviename'`을 생략하면 기본 `DualDiscs.mov` 동영상을 재생합니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/MovieDemos/SimpleMovieDemo.m`
