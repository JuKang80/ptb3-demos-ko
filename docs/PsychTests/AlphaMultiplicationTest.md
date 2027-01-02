# AlphaMultiplicationTest — Alpha 0·1 곱셈 정밀도 검증 테스트

> 📘 원문 번역본: [AlphaMultiplicationTest — 원문 충실 번역](../../docs-full-ko/PsychTests/AlphaMultiplicationTest.md)

OpenGL이 정확한 결과를 보장하는 Alpha 값 0과 1(`Screen` 기준 0과 255)에 대해 모든 Alpha 블렌딩 모드 조합의 곱셈 정밀도를 검증하는 테스트 함수입니다.

## 자주 쓰는 예시

```matlab
AlphaMultiplicationTest;                           % 기본 화면에서 테스트(실패 시 오류 발생)
screenNumber = max(Screen('Screens'));
failFlag = AlphaMultiplicationTest(screenNumber);  % 오류 대신 실패 여부(true/false)만 반환
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `screenNumber` | 테스트 창을 열 디스플레이 화면 번호 | 가장 큰 번호의 화면(`max(Screen('Screens'))`) |

## 주의할 점

- 반환 인자(`failFlag`)를 받지 않고 호출하면 테스트 실패 시 즉시 오류를 발생시키며, 반환 인자를 지정하면 오류 없이 실패 여부만 `true`/`false`로 반환합니다.
- `Screen`의 Alpha 값 범위는 `0~255`이고 OpenGL은 `0~1`로 정규화되어 있으므로, OpenGL Alpha 값 `1`은 `Screen`의 `255`에 해당합니다. 파일 위치는 `Psychtoolbox/PsychTests/AlphaMultiplicationTest.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/AlphaMultiplicationTest](https://psychtoolbox.org/docs/AlphaMultiplicationTest) · 확인: 2026-12-25 · 관련: [AlphaBlendingTest](AlphaBlendingTest.md), [AlphaMultiplicationAccuracyTest](AlphaMultiplicationAccuracyTest.md), [AlphaBlendSettingTest](AlphaBlendSettingTest.md), [BlendFunction](../Screen/BlendFunction.md)</sub>
