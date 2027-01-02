# IsomerizationsInEyeDemo — 사람 눈 광수용체 이성질화 계산 데모

> 📘 원문 번역본: [IsomerizationsInEyeDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/IsomerizationsInEyeDemo.md)

Psychtoolbox 색채·광수용체 루틴을 사용해 사람 눈에서의 광수용체 이성질화(isomerization)율을 계산하는 데모입니다. PR-650 측정 스펙트럼 또는 상대 스펙트럼과 명소시 트롤랜드(photopic troland) 값에서 출발해 계산합니다.

## 자주 쓰는 예시

```matlab
IsomerizationsInEyeDemo;  % 사람 눈 기준 광수용체 이성질화율 계산 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `(없음)` | 입력 인자 없이 실행하는 데모 스크립트 | — |

## 주의할 점

- PR-650 분광방사계로 측정한 `watts/sr-m^2-wlinterval` 단위 스펙트럼이나 상대 스펙트럼과 명소시 트롤랜드 값을 계산 출발점으로 사용합니다.
- 원문 문서에는 이 데모와 관련 광수용체 루틴을 최신 CIE 생리 원추 기본값(`ComputeCIEConeFundamentals` 등) 구현과 더 잘 통합하고 문서화할 필요가 있다는 참고가 포함되어 있습니다.
- 망막 앞 흡수를 제외한 적출 망막 계산 예제는 `IsomerizationsInDishDemo`를 참고합니다. 파일 위치는 `Psychtoolbox/PsychDemos/IsomerizationsInEyeDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/IsomerizationsInEyeDemo](https://psychtoolbox.org/docs/IsomerizationsInEyeDemo) · 확인: 2026-12-26 · 관련: [IsomerizationsInDishDemo](IsomerizationsInDishDemo.md), [CIEConeFundamentalsTest](../PsychTests/CIEConeFundamentalsTest.md)</sub>
