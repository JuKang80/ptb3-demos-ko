# AlphaAdditionTest — 알파 레이어 덧셈 테스트

- 원문: https://psychtoolbox.org/docs/AlphaAdditionTest
- 확인 날짜: 2026-12-25
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
failFlag = AlphaAdditionTest([screenNumber])
```

두 알파 레이어를 덧셈으로 합치고 그 결과를 검증해요.

반환 인자를 주지 않으면 테스트가 실패할 때 오류를 내요. 반환 인자를 주면 오류 없이 실패를 true 반환으로만 알려요.

같이 보기: AlphaBlendingTest, PsychAlphaBlending

원본 파일은 `Psychtoolbox/PsychTests/AlphaAdditionTest.m`이에요.

[역주] 원문 본문은 함수 이름을 "TestAlphaAddition"으로 적어요. 호출 구문의 AlphaAdditionTest와 표기가 달라요.
