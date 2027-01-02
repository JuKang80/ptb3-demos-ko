# WavelengthSamplingTest — 파장 표본 형식 변환 테스트

> 📘 원문 번역본: [WavelengthSamplingTest — 원문 충실 번역](../../docs-full-ko/PsychTests/WavelengthSamplingTest.md)

PTB 색채학에서 사용하는 세 가지 파장 표본 표현(`S-format`, `wls-format`, `struct-format`) 사이의 상호 변환 루틴을 검증하는 테스트 스크립트입니다.

## 자주 쓰는 예시

```matlab
WavelengthSamplingTest;  % S / wls / struct 세 파장 형식 간 변환 일관성 검증
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(인자 없음)* | 스크립트 형태로 실행되며 별도 입력 인자를 받지 않음 | — |

## 주의할 점

- PTB는 파장 표본을 `S-format`(`1×3` 행 벡터 `[start step numberSamples]`), `wls-format`(균일 간격 파장 목록), `struct-format`(`start`, `step`, `numberSamples` 필드 구조체) 세 가지로 표현합니다.
- 사용자 코드에서 파장 정보를 다루기 전에 `MakeItS`, `MakeItWls`, `MakeItStruct` 중 하나를 먼저 호출해 두면 세 형식 모두와 호환되는 코드를 작성할 수 있습니다.
- 스크립트 시작 시 `clear`로 작업 공간 변수를 지우므로 주의합니다.

---
<sub>출처: [psychtoolbox.org/docs/WavelengthSamplingTest](https://psychtoolbox.org/docs/WavelengthSamplingTest) · 확인: 2026-12-26 · 관련: [RodFundamentalTest](RodFundamentalTest.md), [TrolandTest](TrolandTest.md)</sub>
