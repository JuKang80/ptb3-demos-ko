# DriftTexturePrecisionTest — 텍스처 보간 서브픽셀 정밀도 테스트

- 원문: https://psychtoolbox.org/docs/DriftTexturePrecisionTest
- 확인 날짜: 2026-12-25
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
DriftTexturePrecisionTest([highprecision=0][, verbose=0][, filterMode=1])
```

그래픽 하드웨어 텍스처 좌표 보간기의 최소 유용 서브텍셀 단계 크기를 찾아요. 최소 단계 크기는 느린 서브픽셀 스크롤이나 드리프팅 격자 같은 용도에서 하드웨어가 의미 있게 해상할 수 있는 가장 가는 서브픽셀 단계 너비예요.

검정·흰색이 번갈아 나오는 패턴을 그리고 읽어 온 뒤, 패턴을 가로로 조금 이동시켜 다시 그리고 읽어 두 이미지를 비교해요. 다르면 하드웨어가 이중선형 텍스처 보간으로 서브픽셀 증가분을 제대로 이동한 두 이미지로 해상한 것이고, 같으면 증가분이 이 하드웨어에는 너무 작았던 거예요. 차이가 없어질 때까지 단계 크기를 줄이는 반복으로 최소 단계 크기를 찾아요.

ATI Mobility Radeon X1600(예: MacBook Pro)의 최소 해상 가능 단계 크기는 픽셀의 1/64로, 서브픽셀 정확도 6비트에 해당해요.

선택 플래그 `highprecision`을 1이나 2로 두면 8비트 해상도 정수 텍스처 대신 부동소수점 텍스처를 써요. 1은 16bpc 부동소수점 텍스처, 2는 32bpc 부동소수점 텍스처예요. 3이나 4도 16bpc나 32bpc 부동소수점 텍스처를 고르지만, 그래픽 칩의 하드와이어드 보간기 대신 PTB GLSL 보간 셰이더를 추가로 써요. 연산 부담이 커서 느리지만 정밀도와 해상도가 더 높아야 해요.

원본 파일은 `Psychtoolbox/PsychTests/DriftTexturePrecisionTest.m`이에요.

[역주] 원문은 "hardwares", "gfx-hardware", "1/64 th"로 적어요. 소유격 아포스트로피 누락과 표기 차이예요.
