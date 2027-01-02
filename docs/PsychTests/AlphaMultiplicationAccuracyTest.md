# AlphaMultiplicationAccuracyTest — Alpha 곱셈 중간값 정확도 측정

> 📘 원문 번역본: [AlphaMultiplicationAccuracyTest — 원문 충실 번역](../../docs-full-ko/PsychTests/AlphaMultiplicationAccuracyTest.md)

OpenGL Alpha 블렌딩 곱셈 결과를 MATLAB 배정밀도 부동소수점 시뮬레이션과 비교해 0과 1 사이 중간 Alpha 값의 최대 오차와 반올림 방식을 측정하는 테스트 함수입니다.

## 자주 쓰는 예시

```matlab
screenNumber = max(Screen('Screens'));
[maximumError, roundTypeStr, independentFlag] = AlphaMultiplicationAccuracyTest(screenNumber);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `screenNumber` | 테스트 창을 열 디스플레이 화면 번호 | 가장 큰 번호의 화면(`max(Screen('Screens'))`) |

## 주의할 점

- `maximumError`가 `0 <= maximumError < 0.5`이면 가장 가까운 정수 반올림(단일 곱셈 손실 없음), `0.5 <= maximumError < 1`이면 내림·올림(255분의 0.5 추가 오차), `1` 이상이면 비정상입니다. `roundTypeStr`은 `'round'`, `'floor'`, `'ceil'`, `'unknown'` 중 하나를, `independentFlag`는 오차가 블렌딩 인자·표면 선택과 무관한지 여부를 반환합니다.
- OpenGL 픽셀 색상은 8비트 정수로 저장되므로 연속 Alpha 곱셈을 반복하면 `maximumError < 0.5`인 최선의 경우에도 오차가 누적될 수 있습니다. 단일 블렌딩 연산에서도 소스·대상 표면이 더해지기 전에 곱셈이 두 번 일어날 수 있습니다.
- 파일 위치는 `Psychtoolbox/PsychTests/AlphaMultiplicationAccuracyTest.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/AlphaMultiplicationAccuracyTest](https://psychtoolbox.org/docs/AlphaMultiplicationAccuracyTest) · 확인: 2026-12-25 · 관련: [AlphaBlendingTest](AlphaBlendingTest.md), [AlphaMultiplicationTest](AlphaMultiplicationTest.md), [AlphaBlend](../PsychAlphaBlending/AlphaBlend.md), [BlendFunction](../Screen/BlendFunction.md)</sub>
