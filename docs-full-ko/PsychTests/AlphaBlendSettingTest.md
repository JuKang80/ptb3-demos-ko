# AlphaBlendSettingTest — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/AlphaBlendSettingTest
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [AlphaBlendSettingTest — Alpha 블렌딩 설정 읽기 검증 테스트](../../docs/PsychTests/AlphaBlendSettingTest.md)

---

##### > Psychtoolbox > PsychTests

```matlab
failFlag=AlphaBlendSettingTest([screenNumber])
```

`Screen('BlendFunction')`이 이전에 설정된 것과 동일한 `Alpha` 블렌딩 값을 그대로 불러오는지 테스트합니다.

반환 인자를 제공하지 않으면 테스트 실패 시 `TestAlphaBlendSetting`이 오류를 발생시킵니다. 반환 인자를 제공하면 오류를 발생시키지 않고 `true`를 반환하여 테스트 실패만 알립니다.

관련 항목: `AlphaBlendingTest`, `PsychAlphaBlending`

---

- 원문 파일 경로: `Psychtoolbox/PsychTests/AlphaBlendSettingTest.m`
