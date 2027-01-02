# PsychDataPixx(1, clut) — 다음 버퍼 스왑에 CLUT 초고속 업로드 콜백

Psychtoolbox 이미징 파이프라인이 다음 버퍼 스왑(buffer swap) 시점에 지정한 CLUT를 DataPixx 장치로 초고속 업로드하기 위해 호출하는 내부 콜백입니다.

## 자주 쓰는 예시

```matlab
% 내부 전용 콜백: 사용자 코드에서는 Screen('LoadNormalizedGammaTable') 사용
Screen('LoadNormalizedGammaTable', window, clut, 2);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `1` | CLUT 업로드 내부 콜백 식별자 | 필수 |
| `clut` | 다음 버퍼 스왑 시 장치에 업로드할 색상 조회표(CLUT) 행렬 | 필수 |

## 주의할 점

- 이미징 파이프라인 내부 전용 콜백이므로 직접 호출하지 않고 `Screen('LoadNormalizedGammaTable', window, clut, 2)` 또는 `PsychDataPixx('LoadIdentityClut', window)`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychDataPixx](https://psychtoolbox.org/docs/PsychDataPixx) · 확인: 2026-12-25 · 관련: [PsychDataPixx](PsychDataPixx.md), [PsychDataPixx('LoadIdentityClut')](PsychDataPixx-LoadIdentityClut.md), [PsychDataPixx(0)](PsychDataPixx-Callback0.md), [PsychDataPixx(2)](PsychDataPixx-Callback2.md)</sub>
