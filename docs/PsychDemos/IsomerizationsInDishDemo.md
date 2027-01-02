# IsomerizationsInDishDemo — 접시 속 망막 광수용체 이성질화 계산 데모

> 📘 원문 번역본: [IsomerizationsInDishDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/IsomerizationsInDishDemo.md)

Psychtoolbox 색채·광수용체 루틴을 사용해 접시 속 적출 망막 표본의 광수용체 이성질화(isomerization)율을 계산하는 데모입니다. 기니피그 망막 파라미터를 기준으로 망막 앞 흡수(preretinal absorption) 없이 계산합니다.

## 자주 쓰는 예시

```matlab
IsomerizationsInDishDemo;  % 기니피그 적출 망막의 광수용체 이성질화율 계산 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `(없음)` | 입력 인자 없이 실행하는 데모 스크립트 | — |

## 주의할 점

- 기준 광원의 상대 스펙트럼 파일(`spd_apparatusrel.mat`)을 사용해 계산하며, 안구 매질에 의한 망막 앞 흡수는 포함하지 않습니다.
- 원문 문서에는 이 데모와 관련 광수용체 루틴을 최신 CIE 생리 원추 기본값(`ComputeCIEConeFundamentals` 등) 구현과 더 잘 통합하고 문서화할 필요가 있다는 참고가 포함되어 있습니다.
- 사람 눈 대상 계산 예제는 `IsomerizationsInEyeDemo`를 참고합니다. 파일 위치는 `Psychtoolbox/PsychDemos/IsomerizationsInDishDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/IsomerizationsInDishDemo](https://psychtoolbox.org/docs/IsomerizationsInDishDemo) · 확인: 2026-12-26 · 관련: [IsomerizationsInEyeDemo](IsomerizationsInEyeDemo.md), [CIEConeFundamentalsTest](../PsychTests/CIEConeFundamentalsTest.md)</sub>
