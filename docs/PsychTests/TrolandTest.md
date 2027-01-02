# TrolandTest — 단색광 Troland 및 강도 단위 변환 테스트

> 📘 원문 번역본: [TrolandTest — 원문 충실 번역](../../docs-full-ko/PsychTests/TrolandTest.md)

단색광(monochromatic light)을 대상으로 망막 조도(Troland)와 여러 광도·방사 강도 측정값 사이를 변환하는 색채학 루틴을 검증하는 테스트 스크립트입니다.

## 자주 쓰는 예시

```matlab
TrolandTest;  % 단색광 기준 Troland 및 광 강도 단위 변환 루틴 검증
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(인자 없음)* | 스크립트 형태로 실행되며 별도 입력 인자를 받지 않음 | — |

## 주의할 점

- 이 테스트는 단색광 기반 변환 루틴을 검증하며, 전체 스펙트럼 변환이 필요할 때는 `TrolandsToRetIrradiance`와 `RetIrradianceToTrolands` 함수를 참고합니다.
- 파일 위치는 `Psychtoolbox/PsychTests/TrolandTest.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/TrolandTest](https://psychtoolbox.org/docs/TrolandTest) · 확인: 2026-12-26 · 관련: [PupilDiameterTest](PupilDiameterTest.md), [WavelengthSamplingTest](WavelengthSamplingTest.md)</sub>
