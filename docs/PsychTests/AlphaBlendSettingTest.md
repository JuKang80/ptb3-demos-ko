# AlphaBlendSettingTest — Alpha 블렌딩 설정 읽기 검증 테스트

> 📘 원문 번역본: [AlphaBlendSettingTest — 원문 충실 번역](../../docs-full-ko/PsychTests/AlphaBlendSettingTest.md)

`Screen('BlendFunction')`으로 설정한 Alpha 블렌딩 인자 조합을 다시 조회했을 때 동일한 값이 반환되는지 검증하는 테스트 함수입니다.

## 자주 쓰는 예시

```matlab
AlphaBlendSettingTest;                           % 기본 화면에서 테스트(실패 시 오류 발생)
screenNumber = max(Screen('Screens'));
failFlag = AlphaBlendSettingTest(screenNumber);  % 오류 대신 실패 여부(true/false)만 반환
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `screenNumber` | 테스트 창을 열 디스플레이 화면 번호 | 가장 큰 번호의 화면(`max(Screen('Screens'))`) |

## 주의할 점

- 반환 인자(`failFlag`)를 받지 않고 호출하면 테스트 실패 시 즉시 오류를 발생시키며, 반환 인자를 지정하면 오류 없이 실패 여부만 `true`/`false`로 반환합니다.
- 허용되는 모든 소스·대상 Alpha 블렌딩 인자 조합을 순회하며 설정 및 읽기 일관성을 점검합니다. 파일 위치는 `Psychtoolbox/PsychTests/AlphaBlendSettingTest.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/AlphaBlendSettingTest](https://psychtoolbox.org/docs/AlphaBlendSettingTest) · 확인: 2026-12-25 · 관련: [AlphaBlendingTest](AlphaBlendingTest.md), [AlphaAdditionTest](AlphaAdditionTest.md), [BlendFunction](../Screen/BlendFunction.md), [AlphaBlend](../PsychAlphaBlending/AlphaBlend.md)</sub>
