# AlphaBlendingTest — OpenGL 알파 블렌딩 테스트 모음

- 원문: https://psychtoolbox.org/docs/AlphaBlendingTest
- 확인 날짜: 2026-12-25
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
AlphaBlendingTest([screenNumber])
```

OpenGL 알파 블렌딩을 테스트해요. 'PutImage'로 화면에 그리고, 'GetImage'로 실제 값을 읽어 온 뒤, MATLAB에서 계산한 예측값과 비교해요.

따로 구현된 테스트들을 한데 묶은 함수라서, 개별 테스트를 따로 돌리거나 이 함수를 호출해 전부 돌릴 수 있어요.

- AlphaBlendSettingTest — `Screen('BlendFunction')`이 이전에 저장한 알파 값을 그대로 불러오는지 테스트해요.
- AlphaMultiplicationTest — 알파 값 0과 1(Screen 기준 255)의 곱셈이 완벽한 정밀도로 되는지 테스트해요. OpenGL은 이 알파 값들에 대해서만 완벽한 정밀도를 보장해요.
- AlphaMultiplicationAccuracyTest — 0과 1 사이(Screen 기준 0과 255) 알파 값의 정밀도를 재요. 화면에 그린 결과와 배정밀도 부동소수점으로 시뮬레이션한 블렌딩 결과의 차이를 봐요.
- AlphaAdditionTest — 소스와 목적지 항의 덧셈이 완벽한 정밀도를 갖는지 테스트해요.

원본 파일은 `Psychtoolbox/PsychTests/AlphaBlendingTest.m`이에요.

[역주] 원문은 "calcualated"로 적어요. calculated의 오타예요.
