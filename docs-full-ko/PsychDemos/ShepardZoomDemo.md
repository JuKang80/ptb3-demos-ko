# ShepardZoomDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/ShepardZoomDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [ShepardZoomDemo — 시각 셰퍼드 톤 무한 줌 착시 데모](../../docs/PsychDemos/ShepardZoomDemo.md)

---

##### > Psychtoolbox > PsychDemos > OpenGL4MatlabDemos

```matlab
ShepardZoomDemo
```

이 데모는 일종의 시각 버전 셰퍼드 톤 착시(Shepard tone illusion)를 구현합니다. 알파 블렌딩(alpha-blending)을 이용해 여러 텍스처를 서로 교묘하게 혼합하는 `"Spectral Texturing"`이라는 OpenGL 기법을 사용한 무한 확대(infinite zoom)입니다…

이 기법과 자극에 대한 자세한 정보는 다음 주소에서 확인할 수 있습니다:
[https://www.kyb.tuebingen.mpg.de/~berger/spectraltexturing/](https://www.kyb.tuebingen.mpg.de/~berger/spectraltexturing/)

`"Spectral Texturing"` 기법은 Siggraph 2003에서 스케치 논문으로 발표되었습니다:
[https://doi.acm.org/10.1145/965400.965509](https://doi.acm.org/10.1145/965400.965509)

또한 VSS demo night 2004에서도 시연되었습니다.

이 자극을 실험에 자유롭게 사용해도 좋지만, 어떻게 활용하는지 Daniel Berger(`daniel.berger@tuebingen.mpg.de`)에게 친절히 알려 주시기 바랍니다.

이 데모의 원본 코드는 2003년 Daniel Berger가 작성했으며, 2006년 Mario Kleiner가 PsychToolbox에서 사용할 수 있도록 이식했습니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/OpenGL4MatlabDemos/ShepardZoomDemo.m`
