# MelanopsinFundamentalTest — 멜라놉신 기본함수 생성 비교 테스트

> 📘 원문 번역본: [MelanopsinFundamentalTest — 원문 충실 번역](../../docs-full-ko/PsychTests/MelanopsinFundamentalTest.md)

Psychtoolbox의 `DefaultPhotoreceptors`/`FillInPhotoreceptors`로 생성한 멜라놉신 기본함수(melanopsin fundamental)를 Lucas가 제공한 표 형태 기준 함수(`T_melanopsin`)와 그래프로 비교하는 테스트 스크립트입니다.

## 자주 쓰는 예시

```matlab
MelanopsinFundamentalTest;  % 인자 없이 스크립트로 실행해 선형·로그 민감도 비교 그래프 출력
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(인자 없음)* | 스크립트 형태로 실행되며 별도 입력 인자를 받지 않음 | — |

## 주의할 점

- 스크립트 시작 시 `clear; close all;`을 호출해 작업 공간 변수와 열려 있는 그림 창을 모두 초기화하므로, 저장하지 않은 작업 변수가 있을 때 주의해야 합니다.
- 파장별 에너지 민감도(선형 축 및 상용로그 축) 그래프에서 CIE/Lucas 기준 곡선과 PTB 생성 곡선이 일치하는지 시각적으로 검증합니다.
- 파일 위치는 `Psychtoolbox/PsychTests/MelanopsinFundamentalTest.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/MelanopsinFundamentalTest](https://psychtoolbox.org/docs/MelanopsinFundamentalTest) · 확인: 2026-12-26 · 관련: [RodFundamentalTest](RodFundamentalTest.md), [FitConeFundamentalsTest](FitConeFundamentalsTest.md), [CIEConeFundamentalsTest](CIEConeFundamentalsTest.md)</sub>
