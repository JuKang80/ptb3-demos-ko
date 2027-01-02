# CIEConeFundamentalsFieldSizeTest — 10도 초과 시야 크기 CIE 공식 거동 테스트

> 📘 원문 번역본: [CIEConeFundamentalsFieldSizeTest — 원문 충실 번역](../../docs-full-ko/PsychTests/CIEConeFundamentalsFieldSizeTest.md)

CIE 원뿔 기본함수 표준의 10도 상한을 넘는 큰 시야 크기에서 황반 색소 밀도, 색소 광학 밀도, 색대응함수(CMF) 공식이 어떻게 거동하는지 확인하는 테스트 스크립트입니다.

## 자주 쓰는 예시

```matlab
CIEConeFundamentalsFieldSizeTest;  % 인자 없이 스크립트로 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(인자 없음)* | 스크립트 형태로 실행되며 별도 입력 인자를 받지 않음 | — |

## 주의할 점

- 황반 색소 밀도 CIE 지수 공식은 시야가 커질수록 0에 수렴하고, 색소 광학 밀도 공식은 10도 초과 구간에서 상수에 점근하므로 큰 시야에서도 합리적인 1차 추정치로 쓸 수 있습니다.
- 큰 시야 CMF 추정치는 시야 내 공간 변동과 개인차가 크므로, 무음 대체(silent substitution)로 멜라놉신을 분리할 때 원뿔이 의도치 않게 자극될 수 있음에 주의합니다.
- 파일 위치는 `Psychtoolbox/PsychTests/CIEConeFundamentalsFieldSizeTest.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/CIEConeFundamentalsFieldSizeTest](https://psychtoolbox.org/docs/CIEConeFundamentalsFieldSizeTest) · 확인: 2026-12-25 · 관련: [CIEConeFundamentalsTest](CIEConeFundamentalsTest.md), [CIEXYZPhysTest](CIEXYZPhysTest.md)</sub>
