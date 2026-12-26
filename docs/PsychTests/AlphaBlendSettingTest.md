# AlphaBlendSettingTest — 알파 블렌딩 설정 불러오기 테스트

- 원문: https://psychtoolbox.org/docs/AlphaBlendSettingTest
- 확인 날짜: 2026-12-25
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
failFlag = AlphaBlendSettingTest([screenNumber])
```

`Screen('BlendFunction')`이 이전에 설정한 것과 같은 알파 블렌딩 값을 불러오는지 테스트해요.

반환 인자를 주지 않으면 테스트가 실패할 때 오류를 내요. 반환 인자를 주면 오류 없이 실패를 true 반환으로만 알려요.

같이 보기: AlphaBlendingTest, PsychAlphaBlending

원본 파일은 `Psychtoolbox/PsychTests/AlphaBlendSettingTest.m`이에요.

[역주] 원문은 "previoulsy"로 적고, 본문 함수 이름을 "TestAlphaBlendSetting"으로 적어요. previously의 오타와 호출 구문과의 표기 차이예요.
