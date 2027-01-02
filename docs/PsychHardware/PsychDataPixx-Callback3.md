# PsychDataPixx(3) — DataPixx 온스크린 창 종료 내부 콜백

DataPixx 온스크린 창이 닫힐 때 항등 CLUT(identity CLUT) 복원, 기본 비디오 모드 복구, 장치 연결 종료 및 내부 구조체 정리를 수행하는 내부 콜백입니다.

## 자주 쓰는 예시

```matlab
% 내부 전용 콜백: 창을 닫으면 Psychtoolbox가 자동으로 정리 수행
sca;
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `3` | 온스크린 창 종료 시 정리용 내부 콜백 식별자 | 필수 |

## 주의할 점

- `PsychImaging`으로 연 DataPixx 창이 닫힐 때 자동 실행되므로 사용자 스크립트에서 직접 호출하지 않습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychDataPixx](https://psychtoolbox.org/docs/PsychDataPixx) · 확인: 2026-12-25 · 관련: [PsychDataPixx](PsychDataPixx.md), [PsychDataPixx('Close')](PsychDataPixx-Close.md), [PsychDataPixx('LoadIdentityClut')](PsychDataPixx-LoadIdentityClut.md), [PsychDataPixx(2)](PsychDataPixx-Callback2.md)</sub>
