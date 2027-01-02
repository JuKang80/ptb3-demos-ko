# PupilDiameterTest — 휘도 기반 동공 지름 공식 비교 테스트

> 📘 원문 번역본: [PupilDiameterTest — 원문 충실 번역](../../docs-full-ko/PsychTests/PupilDiameterTest.md)

휘도(luminance)에서 동공 지름을 추정하는 세 가지 공식(`Pokorny_Smith`, `Moon_Spencer`, `DeGroot_Gebhard`)과 유효 트롤랜드(effective trolands) 계산 결과를 그래프로 비교하는 테스트 스크립트입니다.

## 자주 쓰는 예시

```matlab
PupilDiameterTest;  % 휘도 구간(10^-5 ~ 10^4)별 동공 지름과 트롤랜드 비교 그래프 출력
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(인자 없음)* | 스크립트 형태로 실행되며 별도 입력 인자를 받지 않음 | — |

## 주의할 점

- 실행하면 `figure(1)`에 휘도별 동공 지름 비교 곡선(`PupilDiameterFromLum`)을, `figure(2)`에 트롤랜드와 유효 트롤랜드 비교 곡선(`EffectiveTrolandsFromLum`)을 덮어 그려 기존 1·2번 그림 창을 초기화합니다.
- `lums`, `diamsPS`, `diamsMS`, `diamsDG`, `trolands0` 등의 변수가 현재 작업 공간에 생성됩니다.
- 파일 위치는 `Psychtoolbox/PsychTests/PupilDiameterTest.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/PupilDiameterTest](https://psychtoolbox.org/docs/PupilDiameterTest) · 확인: 2026-12-26 · 관련: [TrolandTest](TrolandTest.md), [CIEConeFundamentalsTest](CIEConeFundamentalsTest.md)</sub>
