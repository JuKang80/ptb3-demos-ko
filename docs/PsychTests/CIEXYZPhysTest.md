# CIEXYZPhysTest — CIE 생리 기반 XYZ 색대응함수 테스트

> 📘 원문 번역본: [CIEXYZPhysTest — 원문 충실 번역](../../docs-full-ko/PsychTests/CIEXYZPhysTest.md)

CIE 생리 기반(Physiologically based) XYZ 색대응함수 데이터의 파장 샘플링 일관성과 성질을 검증하는 테스트 스크립트입니다.

## 자주 쓰는 예시

```matlab
CIEXYZPhysTest;  % 인자 없이 스크립트로 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(인자 없음)* | 스크립트 형태로 실행되며 별도 입력 인자를 받지 않음 | — |

## 주의할 점

- 스크립트 시작 시 작업 공간 변수와 열려 있는 그림 창을 초기화(`clear; close all;`)하므로 실행 전 작업 중인 데이터를 저장해 두어야 합니다.
- 파일 위치는 `Psychtoolbox/PsychTests/CIEXYZPhysTest.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/CIEXYZPhysTest](https://psychtoolbox.org/docs/CIEXYZPhysTest) · 확인: 2026-12-25 · 관련: [CIEConeFundamentalsTest](CIEConeFundamentalsTest.md), [CIEConeFundamentalsFieldSizeTest](CIEConeFundamentalsFieldSizeTest.md)</sub>
