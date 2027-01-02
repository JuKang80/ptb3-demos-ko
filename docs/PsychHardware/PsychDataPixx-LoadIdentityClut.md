# PsychDataPixx('LoadIdentityClut') — 다음 Flip 시점에 항등 CLUT 업로드

지정한 창의 다음 `Screen('Flip')` 자극 시작 시점에 DataPixx 장치로 항등 CLUT(identity CLUT)를 업로드하는 편의 함수입니다.

## 자주 쓰는 예시

```matlab
PsychDataPixx('LoadIdentityClut', window);
Screen('Flip', window);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `win` | 항등 CLUT를 적용할 DataPixx 온스크린 창 핸들 | 필수 |

## 주의할 점

- 사용자 정의 `clut` 표를 다음 Flip에 맞춰 업로드할 때는 일반 표준 함수인 `Screen('LoadNormalizedGammaTable', window, clut, 2)`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychDataPixx](https://psychtoolbox.org/docs/PsychDataPixx) · 확인: 2026-12-25 · 관련: [PsychDataPixx](PsychDataPixx.md), [PsychDataPixx(1, clut)](PsychDataPixx-Callback1.md), [PsychDataPixx(3)](PsychDataPixx-Callback3.md)</sub>
