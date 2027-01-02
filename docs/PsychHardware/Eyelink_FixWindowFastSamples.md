# Eyelink_FixWindowFastSamples — 빠른 샘플 기반 응시 창 시선 연동 데모

온라인 최신 샘플(`NewestFloatSample`)로 참가자의 시선이 중앙 응시 창 안에 500ms 연속 머무르는지 감지한 뒤 이미지를 제시하는 SR-Research 시선 연동 데모입니다.

## 자주 쓰는 예시

```matlab
% SR-ResearchDemos/GazeContingent/FixWindowFastSamples 경로의 데모 실행
EyeLink_FixWindowFastSamples
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(데모 스크립트)* | `Eyelink('NewFloatSampleAvailable')`·`Eyelink('NewestFloatSample')` 기반 실시간 응시 창 검출 시연 | — |

## 주의할 점

- 각 시행에서 중앙 십자선 응시 500ms 감지 또는 스페이스바 입력 후 이미지가 제시되며, 스페이스바로 시행을 종료합니다.
- 빠른 샘플 방식은 지연이 가장 적지만 모든 연속 샘플을 빠짐없이 읽는 것을 보장하지 않으며 파싱 이벤트 확인은 지원하지 않습니다.

---
<sub>출처: [psychtoolbox.org/docs/SR-ResearchDemos](https://psychtoolbox.org/docs/SR-ResearchDemos) · 확인: 2026-12-24 · 관련: [SR-ResearchDemos](SR-ResearchDemos.md), [GazeContingent](GazeContingent.md), [EyeLink_FixWindowBufferedSamples](EyeLink_FixWindowBufferedSamples.md), [Eyelink('NewestFloatSample')](Eyelink-NewestFloatSample.md)</sub>
