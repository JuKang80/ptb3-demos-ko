# FloatTexturePrecisionTest — 16bpc 부동소수점 Texture 유효 정밀도 테스트

> 📘 원문 번역본: [FloatTexturePrecisionTest — 원문 충실 번역](../../docs-full-ko/PsychTests/FloatTexturePrecisionTest.md)

16bpc 부동소수점 Texture의 유효 정밀도(부호 없는 11비트, 부호 있는 12비트 수준)를 32bpc 기준 Texture와 비교해 시각적으로 확인하는 테스트 함수입니다.

## 자주 쓰는 예시

```matlab
FloatTexturePrecisionTest;  % 16bpc vs 32bpc Texture 정밀도 차이 시각화 테스트 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(인자 없음)* | 인자 없이 호출하며 내부에서 `imagingmode = 0`으로 고정해 실행 | — |

## 주의할 점

- 16bpc 부동소수점 Texture와 32bpc 기준 Texture의 차이를 GLSL 셰이더(`ColorCodeDifferenceImageShader`)로 색상 코딩해 화면에 표시하며, 아무 키나 누르면 종료됩니다.
- 공식 문서 원문에는 부호 없음 11비트·부호 있음 12비트 정밀도 메모만 수록되어 있습니다. 파일 위치는 `Psychtoolbox/PsychTests/FloatTexturePrecisionTest.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/FloatTexturePrecisionTest](https://psychtoolbox.org/docs/FloatTexturePrecisionTest) · 확인: 2026-12-25 · 관련: [MakeTexture](../Screen/MakeTexture.md), [DriftTexturePrecisionTest](DriftTexturePrecisionTest.md), [DrawingIntoTexturesTest](DrawingIntoTexturesTest.md)</sub>
