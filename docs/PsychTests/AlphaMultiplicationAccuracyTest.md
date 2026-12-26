# AlphaMultiplicationAccuracyTest — 알파 곱셈 정확도 측정

- 원문: https://psychtoolbox.org/docs/AlphaMultiplicationAccuracyTest
- 확인 날짜: 2026-12-25
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
[maximumError, roundTypeStr, independentFlag] = AlphaMultiplicationAccuracyTest([screenNumber])
```

알파 블렌딩 곱셈의 정확도를 테스트해요. OpenGL은 값 0과 1에 대해서만 완벽한 알파 곱셈 정확도를 보장하고, 이 함수는 중간값의 정확도를 재요.

반환값 maximumError는 OpenGL 알파 곱셈과 MATLAB에서 배정밀도 부동소수점 곱셈으로 시뮬레이션한 알파 블렌딩 사이의 최대 부호 없는 차이예요.

maximumError 값은 세 범주로 나뉘어요.

- 0 <= maximumError < 0.5: OpenGL이 가장 가까운 정수로 반올림해요. 한 번의 곱셈에서는 정확도 손실이 없어요.
- 0.5 <= maximumError < 1: OpenGL이 절삭하거나 올림해요. 한 번의 곱셈에서, 부동소수점으로 휘도를 곱하고 반올림하는 것보다 정확도가 255분의 0.5만큼 더 어긋나요.
- maximumError >= 1: 뭔가 잘못된 거예요.

OpenGL 알파 곱셈이 가장 가까운 정수로 반올림하는지, 내림하는지, 올림하는지도 판별해서 roundTypeStr에 "round", "floor", "ceil" 중 하나로 반환해요. 반올림 방식을 판별할 수 없으면 "unknown"을 반환해요.

곱셈 오차가 블렌딩 인자 문자열과 블렌딩 표면 선택과 무관한지도 테스트해서 independentFlag에 그 결과를 담아요.

OpenGL에서 픽셀 색상 성분은 결국 비디오 RAM에 8비트 정수로 인코딩되므로, OpenGL 알파 곱셈 결과는 부동소수점 계산으로 예측한 것보다 덜 정확해요. OpenGL이 가장 가까운 정수로 반올림하면 알파 곱셈 오차는 0.5보다 작아져요. 이게 픽셀 색상 성분의 정밀도 한계예요. 그래서 알파 블렌딩이 가장 가까운 정수로 반올림할 때는, MATLAB에서 부동소수점 정밀도로 픽셀 값을 계산한 뒤 표시용 정수 픽셀 값으로 반올림하는 것보다 정확도를 더 잃지 않아요.

오차는 누적돼요. 이전 곱셈의 곱이 다음 곱셈의 인자가 되는 반복 알파 곱셈은, 0 <= maximumError < 0.5인 최상의 반올림 경우에도 큰 오차를 만들 수 있어요. 한 번의 알파 블렌딩 연산에서도 소스와 목적지 표면이 더해지기 전에 둘 다 곱해질 수 있어 곱셈이 두 번 일어날 수 있어요.

OpenGL이 아무것도 보장하지 않기 때문에 블렌딩 정확도를 테스트한다고 원문이 적어요. 원문은 OpenGL 알파 곱셈 정책 요약을 인용해요. 요지는, 블렌딩 식이 겉보기에는 정밀해 보여도 블렌딩이 부정확한 정수 색상 값으로 동작하므로 연산이 정확히 규정돼 있지 않다는 거예요. 다만 1이어야 하는 블렌드 인자는 피승수를 바꾸지 않는 것이 보장되고, 0인 블렌드 인자는 피승수를 0으로 줄여요.

같이 보기: AlphaBlendingTest, PsychAlphaBlending

원본 파일은 `Psychtoolbox/PsychTests/AlphaMultiplicationAccuracyTest.m`이에요.

[역주] 원문은 "multiplicaion", "prevoius", "multipliations", "becasue", "gurantees", "multiplician", "double-precisions"로 적어요. 오타예요. 인용된 Microsoft 문서 URL이 지금도 유효한지는 미확인이에요.
