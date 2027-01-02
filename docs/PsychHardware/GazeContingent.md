# GazeContingent — 시선 연동(gaze-contingent) EyeLink 데모 폴더

> 📘 원문 번역본: [GazeContingent — 원문 충실 번역](../../docs-full-ko/PsychHardware/GazeContingent.md)

참가자의 실시간 시선 위치나 파싱된 시선 이벤트에 따라 화면 자극을 동적으로 갱신하는 SR-Research 데모 모음 폴더입니다.

## 자주 쓰는 예시

```matlab
help GazeContingent
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(폴더 개요)* | 응시 창(`FixWindowBufferedSamples`, `FixWindowFastSamples`) 및 시선 연동 그리기(`GCFastSamples`, `GCBufferedEvents`) 하위 폴더 포함 | — |

## 주의할 점

- 경로는 `Psychtoolbox/PsychHardware/EyelinkToolbox/EyelinkDemos/SR-ResearchDemos/GazeContingent/`입니다.
- 최소 지연이 중요하면 `FastSamples` 계열을, 누락 없는 전수 샘플이나 이벤트 파싱이 필요하면 `Buffered` 계열 예제를 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/GazeContingent](https://psychtoolbox.org/docs/GazeContingent) · 확인: 2026-12-24 · 관련: [SR-ResearchDemos](SR-ResearchDemos.md), [GCFastSamples](GCFastSamples.md), [GCBufferedEvents](GCBufferedEvents.md), [Eyelink_FixWindowFastSamples](Eyelink_FixWindowFastSamples.md), [EyeLink_FixWindowBufferedSamples](EyeLink_FixWindowBufferedSamples.md)</sub>
