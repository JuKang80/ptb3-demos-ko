# CalDemo — PsychCal 디스플레이 보정 구조·루틴 기본 데모

> 📘 원문 번역본: [CalDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/CalDemo.md)

`PsychCal` 색 보정 데이터 구조와 관련 보정 루틴의 기본 사용법을 대화식으로 보여 주는 데모 스크립트입니다.

## 자주 쓰는 예시

```matlab
CalDemo; % 실행 후 명령 창 안내에 따라 보정 파일 이름(기본 PTB3TestCal)과 감마 방식 입력
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(입력 인자 없음)* | 명령 창 입력으로 보정 파일 이름과 감마 피팅 방식을 받아 실행하는 스크립트 | — |

## 주의할 점

- 기존 Psychtoolbox 보정 구조체와 객체 지향 `@CalStruct` 보정 방식(BrainardLabToolbox) 모두에서 동작하도록 설계되어 있습니다.
- 현대 그래픽 하드웨어는 감마 `CLUT` 크기가 항상 256칸이 아니므로, 256칸을 가정하지 않고 보정 데이터의 `gammaTable`에서 실제 크기를 읽어 처리합니다.
- 파일 위치는 `Psychtoolbox/PsychDemos/CalDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/CalDemo](https://psychtoolbox.org/docs/CalDemo) · 확인: 2026-12-26 · 관련: [DKLDemo](DKLDemo.md), [RenderDemo](RenderDemo.md)</sub>
