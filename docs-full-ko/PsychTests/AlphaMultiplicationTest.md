# AlphaMultiplicationTest — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/AlphaMultiplicationTest
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [AlphaMultiplicationTest — Alpha 0·1 곱셈 정밀도 검증 테스트](../../docs/PsychTests/AlphaMultiplicationTest.md)

---

##### > Psychtoolbox > PsychTests

```matlab
passedFlag=AlphaMultipicationTest([screenNumber])
```

### `AlphaMultiplicationTest`:

`Alpha` 값 `0`과 `1`에 대해 완벽한 `Alpha` 곱셈 정밀도를 테스트합니다. OpenGL은 이 두 `Alpha` 값에 대해서만 정확한 `Alpha` 곱셈을 보장합니다. `TestTestAlphaMultipicationAlphaTimes`가 그 보장을 테스트합니다.

모든 `Alpha` 모드를 모든 조합으로 테스트합니다. 이는 `Screen`이 모드를 올바르게 설정하는지 검증합니다.

`Screen`의 `Alpha` 값은 `0`–`255` 범위에 있는 반면 OpenGL의 `Alpha` 값은 `0`–`1` 사이로 정규화되어 있음에 유의하십시오. OpenGL `Alpha` 값 `1`은 `Screen` `Alpha` 값 `255`에 해당합니다.

반환 인자를 제공하지 않으면 테스트 실패 시 `AlphaMultiplicationTest`가 오류를 발생시킵니다. 반환 인자를 제공하면 오류를 발생시키지 않고 `true`를 반환하여 테스트 실패만 알립니다.

관련 항목: `AlphaBlendingTest`, `PsychAlphaBlending`

---

- 원문 파일 경로: `Psychtoolbox/PsychTests/AlphaMultiplicationTest.m`
