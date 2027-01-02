# PsychDataPixx('PerformPostWindowOpenSetup') — 창 열기 후 내부 초기화 수행

`PsychImaging('OpenWindow')`가 DataPixx 온스크린 창을 연 직후 필요한 저수준 설정을 모두 마무리하는 내부 명령입니다.

## 자주 쓰는 예시

```matlab
% 내부 전용 명령: 사용자 코드에서는 PsychImaging('OpenWindow')가 자동 호출
PsychImaging('PrepareConfiguration');
PsychImaging('AddTask', 'General', 'UseDataPixx');
window = PsychImaging('OpenWindow', screenNumber, 0.5);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(내부 전용)* | 별도 인자 없이 `PsychImaging` 파이프라인이 창 생성 직후 자동 호출 | — |

## 주의할 점

- Psychtoolbox 내부 전용 명령이므로 사용자 스크립트에서 직접 호출하지 않습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychDataPixx](https://psychtoolbox.org/docs/PsychDataPixx) · 확인: 2026-12-25 · 관련: [PsychDataPixx](PsychDataPixx.md), [PsychDataPixx('CheckGPUSanity')](PsychDataPixx-CheckGPUSanity.md), [PsychImaging](../PsychImaging.md)</sub>
