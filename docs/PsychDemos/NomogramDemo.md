# NomogramDemo — 광수용체 노모그램 모양 비교 데모

> 📘 원문 번역본: [NomogramDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/NomogramDemo.md)

여러 광수용체 노모그램(photoreceptor nomogram)의 스펙트럼 모양을 계산해 비교하는 스크립트 데모입니다. Baylor, Dawis, Govardovskii, Lamb 및 Stockman-Sharpe 노모그램의 흡광도(absorbance)와 흡수율(absorptance) 곡선을 함께 그려 비교합니다.

## 자주 쓰는 예시

```matlab
NomogramDemo;  % 광수용체 노모그램 비교 그래프 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(입력 인자 없음)* | 별도 인자 없이 스크립트를 직접 실행하여 주요 광수용체 노모그램 곡선을 비교 | — |

## 주의할 점

- 스크립트 시작 시 `clear; close all`로 작업 공간 변수와 열려 있는 그래프 창을 초기화하므로 실행 전 작업 내용을 저장합니다.
- 파장 범위나 최대 감도 파장(`lambdaMax`)을 바꾸려면 로컬 파일 `Psychtoolbox/PsychDemos/NomogramDemo.m` 내부 파라미터를 직접 수정합니다.

---
<sub>출처: [psychtoolbox.org/docs/NomogramDemo](https://psychtoolbox.org/docs/NomogramDemo) · 확인: 2026-12-26</sub>
