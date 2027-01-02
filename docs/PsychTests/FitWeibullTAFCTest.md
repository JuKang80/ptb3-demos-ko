# FitWeibullTAFCTest — 2AFC/TAFC 데이터 Weibull 적합 테스트

> 📘 원문 번역본: [FitWeibullTAFCTest — 원문 충실 번역](../../docs-full-ko/PsychTests/FitWeibullTAFCTest.md)

2대안 강제선택(2AFC·TAFC) 응답 데이터에 Weibull 정신물리 함수를 적합하는 기능을 간단히 검증하는 테스트 스크립트입니다.

## 자주 쓰는 예시

```matlab
FitWeibullTAFCTest;  % 인자 없이 스크립트로 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(인자 없음)* | 스크립트 형태로 실행되며 별도 입력 인자를 받지 않음 | — |

## 주의할 점

- 내부 적합 루틴이 MATLAB Optimization Toolbox에 의존하므로, 해당 툴박스가 설치된 환경에서 실행해야 합니다.
- 실제 데이터 적합에 사용하는 함수 규약은 `FitWeibTAFC` 문서를 참고합니다. 파일 위치는 `Psychtoolbox/PsychTests/FitWeibullTAFCTest.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/FitWeibullTAFCTest](https://psychtoolbox.org/docs/FitWeibullTAFCTest) · 확인: 2026-12-26 · 관련: [FitWeibTAFC](../Psychometric/FitWeibTAFC.md), [ComputeWeibTAFC](../Psychometric/ComputeWeibTAFC.md), [FitWeibullYNTest](FitWeibullYNTest.md)</sub>
