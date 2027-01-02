# PsychDataPixx(-1) — PSYNC된 RegWrRd 즉시 전송 내부 콜백

대기 중인 PSYNC 요청이 있을 때 PSYNC된 `RegWrRd` 명령을 드라이버에 즉시 전송하도록 지시하는 내부 콜백입니다.

## 자주 쓰는 예시

```matlab
% 내부 전용 콜백: PSYNC 요청은 PsychDataPixx('RequestPsyncedUpdate')로 예약
PsychDataPixx('RequestPsyncedUpdate');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `-1` | 대기 중인 PSYNC `RegWrRd` 즉시 전송 내부 콜백 식별자(대기 항목이 없으면 no-op) | 필수 |

## 주의할 점

- Psychtoolbox 내부 전용 콜백이며, PSYNC가 대기 중이 아닐 때는 아무 작업도 수행하지 않습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychDataPixx](https://psychtoolbox.org/docs/PsychDataPixx) · 확인: 2026-12-25 · 관련: [PsychDataPixx](PsychDataPixx.md), [PsychDataPixx('RequestPsyncedUpdate')](PsychDataPixx-RequestPsyncedUpdate.md), [PsychDataPixx(0)](PsychDataPixx-Callback0.md)</sub>
