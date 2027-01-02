# BitsPlusMovieDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/BitsPlusMovieDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [BitsPlusMovieDemo — Bits++ CLUT 애니메이션 역위상 격자 데모](../../docs/PsychHardware/BitsPlusMovieDemo.md)

---

##### > Psychtoolbox > PsychHardware > BitsPlusToolbox > BitsPlusDemos

```matlab
BitsPlusMovieDemo
```

`BitsPlusMovieDemo`는 Bits++ 장치를 사용하여 룩업 테이블(lookup table) 애니메이션으로 역위상 깜빡임 격자(counterphase flickering grating)를 표시합니다.

블릿(blit) 작업이 빠르게 수행되도록 미리 CLUT를 계산해 오프스크린(offscreen) 메모리에 작성해 두어야 합니다. 이 예제에서는 각 CLUT가 개별 오프스크린 창에 들어갑니다. 실제 응용 프로그램에서는 하나의 큰 오프스크린 창을 할당하고 각 CLUT를 그 안의 서로 다른 사각형 영역(`rect`)에 배치하면 사전 계산 속도가 훨씬 빨라진다는 점을 확인했습니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/BitsPlusToolbox/BitsPlusDemos/BitsPlusMovieDemo.m`
