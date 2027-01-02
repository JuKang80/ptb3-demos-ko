# AlphaBlendingTest — OpenGL Alpha 블렌딩 통합 테스트

> 📘 원문 번역본: [AlphaBlendingTest — 원문 충실 번역](../../docs-full-ko/PsychTests/AlphaBlendingTest.md)

`Screen('PutImage')`로 화면에 그린 뒤 `Screen('GetImage')`로 읽어 온 픽셀 값을 MATLAB 예측값과 비교해 OpenGL Alpha 블렌딩을 종합 검증하는 테스트 함수입니다.

## 자주 쓰는 예시

```matlab
AlphaBlendingTest;                      % 기본 화면에서 전체 Alpha 블렌딩 테스트 실행
screenNumber = max(Screen('Screens'));
AlphaBlendingTest(screenNumber);        % 지정한 화면에서 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `screenNumber` | 테스트 창을 열 디스플레이 화면 번호 | 가장 큰 번호의 화면(`max(Screen('Screens'))`) |

## 주의할 점

- `AlphaBlendSettingTest`(블렌딩 설정 읽기), `AlphaMultiplicationTest`(Alpha 0·1 곱셈 정밀도), `AlphaMultiplicationAccuracyTest`(중간 Alpha 값 곱셈 오차), `AlphaAdditionTest`(덧셈 블렌딩 정밀도) 4개 개별 테스트를 한꺼번에 실행합니다.
- OpenGL은 Alpha 값 0과 1(`Screen` 기준 0과 255)에 대해서만 완벽한 곱셈 정밀도를 보장하므로, 중간값 정밀도는 오차 측정 결과로 확인합니다. 파일 위치는 `Psychtoolbox/PsychTests/AlphaBlendingTest.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/AlphaBlendingTest](https://psychtoolbox.org/docs/AlphaBlendingTest) · 확인: 2026-12-25 · 관련: [AlphaBlendSettingTest](AlphaBlendSettingTest.md), [AlphaMultiplicationTest](AlphaMultiplicationTest.md), [AlphaMultiplicationAccuracyTest](AlphaMultiplicationAccuracyTest.md), [AlphaAdditionTest](AlphaAdditionTest.md), [BlendFunction](../Screen/BlendFunction.md)</sub>
