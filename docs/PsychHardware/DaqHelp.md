# DaqHelp — 모든 Daq 함수 도움말 일괄 출력

> 📘 원문 번역본: [DaqHelp — 원문 충실 번역](../../docs-full-ko/PsychHardware/DaqHelp.md)

`PsychHardware/Daq/` 폴더의 주요 Daq 함수 도움말을 MATLAB 명령 창에 차례대로 출력하는 스크립트입니다.

## 자주 쓰는 예시

```matlab
DaqHelp                 % 모든 Daq 함수의 도움말을 순서대로 출력
help DaqFunctions       % 함수 이름과 한 줄 요약만 빠르게 확인
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(인자 없는 스크립트)* | `DaqAIn`부터 주요 Daq 함수들에 `help`를 연속 호출 | — |

## 주의할 점

- 출력량이 많으므로 특정 함수의 사용법만 빠르게 찾을 때는 `help DaqAIn`처럼 개별 함수 도움말이나 `DaqFunctions` 문서를 보는 편이 효율적입니다.

---
<sub>출처: [psychtoolbox.org/docs/DaqHelp](https://psychtoolbox.org/docs/DaqHelp) · 확인: 2026-12-23 · 관련: [DaqFunctions](DaqFunctions.md), [DaqCalls](DaqCalls.md), [Daq](Daq.md)</sub>
