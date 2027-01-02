# PlayInterlacedMovieDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PlayInterlacedMovieDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PlayInterlacedMovieDemo — 인터레이스 동영상 실시간 디인터레이스 데모](../../docs/PsychDemos/PlayInterlacedMovieDemo.md)

---

##### > Psychtoolbox > PsychDemos > MovieDemos

```matlab
PlayInterlacedMovieDemo(moviename)
```

인터레이스 동영상(interlaced movies) 재생을 보여 주는 간단한 데모입니다. 동영상의 입력 이미지는 간단한 GLSL 디인터레이스 셰이더(deinterlace shader)를 사용해 실시간으로(on-the-fly) 디인터레이싱됩니다.

이 데모는 `'moviename'` 파일에서 동영상을 읽어 한 번 재생한 뒤 종료합니다.

NVidia GeforceFX 5200 또는 ATI Radeon 9600 이상, 혹은 Intel GMA 950에서 동작해야 합니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/MovieDemos/PlayInterlacedMovieDemo.m`
