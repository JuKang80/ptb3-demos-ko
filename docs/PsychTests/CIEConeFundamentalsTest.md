# CIEConeFundamentalsTest — CIE 원뿔 기본함수 루틴 검증·예시

> 📘 원문 번역본: [CIEConeFundamentalsTest — 원문 충실 번역](../../docs-full-ko/PsychTests/CIEConeFundamentalsTest.md)

CIE 170-1:2006 표준에 따라 원뿔 기본함수(cone fundamentals)를 생성하는 루틴을 검증하고, 하위 광수용체 파라미터에서 기본함수를 재구성하는 사용법을 시연하는 테스트 스크립트입니다.

## 자주 쓰는 예시

```matlab
CIEConeFundamentalsTest;  % 인자 없이 스크립트로 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(인자 없음)* | 스크립트 형태로 실행되며 별도 입력 인자를 받지 않음 | — |

## 주의할 점

- 표로 정리된 LMS 흡광도에서 출발하면 Stockman/Sharpe 2도·10도 기본함수를 매우 정밀하게 재구성하지만, 노모그램과 권장 lambda-max 값으로 흡광도를 생성할 때는 일치도가 다소 떨어집니다(`StockmanSharpeNomogram.m` 참고).
- `ComputeCIEConeFundamentals`, `DefaultPhotoreceptors`, `FillInPhotoreceptors` 등 광수용체 양자 감도 계산 루틴과 연계해 동작합니다. 파일 위치는 `Psychtoolbox/PsychTests/CIEConeFundamentalsTest.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/CIEConeFundamentalsTest](https://psychtoolbox.org/docs/CIEConeFundamentalsTest) · 확인: 2026-12-25 · 관련: [CIEConeFundamentalsFieldSizeTest](CIEConeFundamentalsFieldSizeTest.md), [CIEXYZPhysTest](CIEXYZPhysTest.md), [IsomerizationsInDishDemo](../PsychDemos/IsomerizationsInDishDemo.md), [IsomerizationsInEyeDemo](../PsychDemos/IsomerizationsInEyeDemo.md)</sub>
