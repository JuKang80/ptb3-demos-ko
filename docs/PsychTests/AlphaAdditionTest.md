# AlphaAdditionTest — Alpha 레이어 덧셈 블렌딩 검증 테스트

> 📘 원문 번역본: [AlphaAdditionTest — 원문 충실 번역](../../docs-full-ko/PsychTests/AlphaAdditionTest.md)

두 Alpha 레이어를 덧셈 블렌딩으로 합성한 결과가 기대값(`AlphaSum`)과 일치하는지 검증하는 테스트 함수입니다.

## 자주 쓰는 예시

```matlab
AlphaAdditionTest;                           % 기본 화면에서 테스트(실패 시 오류 발생)
screenNumber = max(Screen('Screens'));
failFlag = AlphaAdditionTest(screenNumber);  % 오류 대신 실패 여부(true/false)만 반환
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `screenNumber` | 테스트 창을 열 디스플레이 화면 번호 | 가장 큰 번호의 화면(`max(Screen('Screens'))`) |

## 주의할 점

- 반환 인자(`failFlag`)를 받지 않고 호출하면 테스트 실패 시 즉시 오류를 발생시키며, 반환 인자를 지정하면 오류 없이 실패 여부만 `true`/`false`로 반환합니다.
- 파일 위치는 `Psychtoolbox/PsychTests/AlphaAdditionTest.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/AlphaAdditionTest](https://psychtoolbox.org/docs/AlphaAdditionTest) · 확인: 2026-12-25 · 관련: [AlphaBlendingTest](AlphaBlendingTest.md), [AlphaBlendSettingTest](AlphaBlendSettingTest.md), [AlphaSum](../PsychAlphaBlending/AlphaSum.md), [BlendFunction](../Screen/BlendFunction.md)</sub>
