# FitConeFundamentalsTest — 광색소 노모그램으로 CIE 원뿔 기본함수 적합 탐색

> 📘 원문 번역본: [FitConeFundamentalsTest — 원문 충실 번역](../../docs-full-ko/PsychTests/FitConeFundamentalsTest.md)

최대 흡수 파장(`lambdaMax`)을 변화시키며 여러 광색소 노모그램(nomogram) 흡광도로 CIE 원뿔 기본함수(cone fundamentals)를 얼마나 잘 적합할 수 있는지 탐색하는 테스트 스크립트입니다.

## 자주 쓰는 예시

```matlab
FitConeFundamentalsTest;  % 인자 없이 스크립트로 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(인자 없음)* | 스크립트 형태로 실행되며 별도 입력 인자를 받지 않음 | — |

## 주의할 점

- 원문 저자(DHB) 메모에 따르면 CIE 2도 기본함수 기준으로는 StockmanSharpe 노모그램과 그 공칭 `lambdaMax` 조합이 현재 가장 실용적이며, 공칭 노모그램 적합 편차는 Stockman-Sharpe와 Smith-Pokorny 기본함수 간 차이보다 작습니다.
- ser/ala 다형성을 반영한 새 노모그램이나 밀도(density) 파라미터까지 함께 탐색하는 확장은 가능하지만, 로그 파장 축에서 광색소 흡광도 형태가 일정하다는 가정을 유지할 때 실질적 이득은 확실하지 않습니다.
- MATLAB과 GNU Octave 모두 지원합니다. 파일 위치는 `Psychtoolbox/PsychTests/FitConeFundamentalsTest.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/FitConeFundamentalsTest](https://psychtoolbox.org/docs/FitConeFundamentalsTest) · 확인: 2026-12-26 · 관련: [CIEConeFundamentalsTest](CIEConeFundamentalsTest.md), [CIEConeFundamentalsFieldSizeTest](CIEConeFundamentalsFieldSizeTest.md), [CIEXYZPhysTest](CIEXYZPhysTest.md)</sub>
