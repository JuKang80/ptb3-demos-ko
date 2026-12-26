# AlphaMultiplicationTest — 알파 곱셈 정밀도 테스트

- 원문: https://psychtoolbox.org/docs/AlphaMultiplicationTest
- 확인 날짜: 2026-12-25
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
passedFlag = AlphaMultiplicationTest([screenNumber])
```

알파 값 0과 1에 대해 알파 곱셈이 완벽한 정밀도로 되는지 테스트해요. OpenGL은 이 알파 값들에 대해서만 정확한 알파 곱셈을 보장하고, 이 함수가 그 보장을 검사해요.

모든 알파 모드를 모든 조합으로 테스트해서 Screen이 모드를 제대로 설정하는지 검증해요.

Screen 알파 값은 0~255 범위이고 OpenGL 알파 값은 0~1로 정규화돼 있어요. OpenGL 알파 값 1이 Screen 알파 값 255와 같아요.

반환 인자를 주지 않으면 테스트가 실패할 때 오류를 내요. 반환 인자를 주면 오류 없이 실패를 true 반환으로만 알려요.

같이 보기: AlphaBlendingTest, PsychAlphaBlending

원본 파일은 `Psychtoolbox/PsychTests/AlphaMultiplicationTest.m`이에요.

[역주] 원문 호출 구문은 "AlphaMultipicationTest"로 적고, 본문에는 "muliplicaion"과 "TestTestAlphaMultipicationAlphaTimes" 표기가 나와요. multiplication 계열 오타예요. 또 반환값 이름이 passedFlag인데 본문은 실패 시 true를 반환한다고 적어, 이름과 설명이 어긋나 보여 실제 반환 의미는 미확인이에요.
