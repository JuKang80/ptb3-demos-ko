# PsychDataPixx(0) — Flip 시점 내부 콜백

`Screen('Flip')` 실행 시점에 Psychtoolbox가 자동으로 호출해 대기 중인 DataPixx 작업을 처리하는 내부 콜백입니다.

## 자주 쓰는 예시

```matlab
% 내부 전용 콜백: 사용자 스크립트에서는 Screen('Flip')을 호출하면 자동 실행
onsetTime = Screen('Flip', window);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `0` | Flip 시점 내부 콜백 식별자(CLUT 갱신, PSYNC 픽셀 시퀀스 기록, 타임스탬프 준비 수행) | 필수 |

## 주의할 점

- Psychtoolbox 이미징 파이프라인 내부 전용 콜백이므로 사용자 스크립트에서 직접 호출하지 않습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychDataPixx](https://psychtoolbox.org/docs/PsychDataPixx) · 확인: 2026-12-25 · 관련: [PsychDataPixx](PsychDataPixx.md), [PsychDataPixx(1, clut)](PsychDataPixx-Callback1.md), [PsychDataPixx(2)](PsychDataPixx-Callback2.md), [PsychDataPixx(-1)](PsychDataPixx-CallbackMinus1.md)</sub>
