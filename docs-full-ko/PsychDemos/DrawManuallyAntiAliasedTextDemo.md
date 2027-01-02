# DrawManuallyAntiAliasedTextDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/DrawManuallyAntiAliasedTextDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [DrawManuallyAntiAliasedTextDemo — 셰이더 기반 수동 안티앨리어싱 텍스트 데모](../../docs/PsychDemos/DrawManuallyAntiAliasedTextDemo.md)

---

##### > Psychtoolbox > PsychDemos

```matlab
DrawManuallyAntiAliasedTextDemo([textSize=96])
```

특수 목적의 응용을 위해 텍스트를 수동으로 안티앨리어싱(anti-alias)합니다.

이 데모는 어떤 이유로 운영체제 내장 텍스트 안티앨리어싱을 사용할 수 없을 때 어느 정도 안티앨리어싱된 텍스트를 효율적으로 그리는 방법을 보여 줍니다.

먼저 안티앨리어싱 없이 텍스트를 크게 확대해 오프스크린 창(offscreen window)에 그립니다. 그다음 Alpha 블렌딩과 이중선형 텍스처 필터링(bilinear texture filtering)을 적용하면서 50% 크기로 축소하여 온스크린 창(onscreen window)에 그립니다. 그리는 과정에서 GLSL 셰이더 기반 가우시안 블러 연산자(gaussian blur operator)를 적용해 텍스트 윤곽선에서 앨리어싱으로 발생하는 고주파 경계를 줄입니다.

이 기능이 동작하려면 최신 그래픽 카드가 필요하며 운영체제의 내장 안티앨리어싱만큼 효율적이지는 않지만, 올바르게 구현하면 여전히 꽤 빠르게 동작합니다.

참고 항목(see also): `PsychDemos`

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/DrawManuallyAntiAliasedTextDemo.m`
