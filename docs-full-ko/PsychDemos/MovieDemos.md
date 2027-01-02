# MovieDemos — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/MovieDemos
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [MovieDemos — GStreamer 동영상 재생 데모 모음](../../docs/PsychDemos/MovieDemos.md)

---

##### > Psychtoolbox > PsychDemos > MovieDemos

`Psychtoolbox:PsychDemos:MovieDemos`

`GStreamer` 동영상 재생 함수 사용법을 시연하는 데모들입니다. 자세한 정보는 해당 `Screen` 하위 함수들의 도움말을 참고하십시오.

- `SimpleMovieDemo`: 동영상을 재생하는 가장 단순한 데모입니다.
- `PlayMoviesDemo`: 한 번에 하나의 동영상을 소리와 함께 간단히 재생하는 방법을 보여 줍니다.
- `PlayDualMoviesDemo`: `PlayMoviesDemo`와 동일하지만 두 개의 동영상을 병렬로 재생합니다.
- `PlayInterlacedMovieDemo`: GLSL 실시간 비디오 디인터레이서(deinterlacer) 사용법을 보여 주는 간단한 데모입니다.
- `PlayMoviesWithoutGapDemo1`: 끊김 없는 재생(gap-less playback)을 위해 하나의 동영상을 재생하는 동안 다른 동영상을 미리 엽니다.
- `PlayMoviesWithoutGapDemo2`: `GStreamer` 전용으로, 끊김 없는 재생의 최적화 버전입니다. 동영상 사이의 간격을 줄이기 위해 백그라운드에서 다음 동영상을 미리 불러옵니다.
- `DetectionRTInVideoDemo`: 제시된 동영상 파일에서 특정 사건이 감지되었을 때 반응 시간(reaction times)을 수집하는 방법을 보여 줍니다. 타이밍이 정확하도록 신경 써서 구현했습니다.
- `LoadMovieIntoTexturesDemo`: 임의의 속도와 순서로 빠르게 재생할 수 있도록 동영상을 텍스처 스택으로 빠르게 불러옵니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/MovieDemos/Contents.m`
