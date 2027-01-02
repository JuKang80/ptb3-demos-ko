# AlphaAdditionTest — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/AlphaAdditionTest
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [AlphaAdditionTest — Alpha 레이어 덧셈 블렌딩 검증 테스트](../../docs/PsychTests/AlphaAdditionTest.md)

---

##### > Psychtoolbox > PsychTests

```matlab
failFlag=AlphaAdditionTest([screenNumber])
```

두 개의 `Alpha` 레이어를 덧셈(addition)으로 결합하고 결과를 검증합니다.

반환 인자를 제공하지 않으면 테스트 실패 시 `TestAlphaAddition`이 오류를 발생시킵니다. 반환 인자를 제공하면 오류를 발생시키지 않고 `true`를 반환하여 테스트 실패만 알립니다.

관련 항목: `AlphaBlendingTest`, `PsychAlphaBlending`

---

- 원문 파일 경로: `Psychtoolbox/PsychTests/AlphaAdditionTest.m`
