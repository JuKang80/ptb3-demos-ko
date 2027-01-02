# FitCumNormYNTest — 예/아니오 데이터 누적 정규분포 적합 테스트

> 📘 원문 번역본: [FitCumNormYNTest — 원문 충실 번역](../../docs-full-ko/PsychTests/FitCumNormYNTest.md)

예/아니오(yes-no) 정신물리학 응답 데이터에 누적 정규분포(cumulative normal) 함수를 적합하는 루틴의 동작을 확인하는 테스트 스크립트입니다.

## 자주 쓰는 예시

```matlab
FitCumNormYNTest;  % 인자 없이 스크립트로 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(인자 없음)* | 스크립트 형태로 실행되며 별도 입력 인자를 받지 않음 | — |

## 주의할 점

- `FitWeibullYN` 테스트를 바탕으로 작성되었으며, 실제 누적 정규분포 적합 함수의 입출력 규약은 `FitCumNormYN` 문서를 참고합니다. 파일 위치는 `Psychtoolbox/PsychTests/FitCumNormYNTest.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/FitCumNormYNTest](https://psychtoolbox.org/docs/FitCumNormYNTest) · 확인: 2026-12-26 · 관련: [FitCumNormYN](../Psychometric/FitCumNormYN.md), [FitWeibullYNTest](FitWeibullYNTest.md), [FitWeibullTAFCTest](FitWeibullTAFCTest.md)</sub>
