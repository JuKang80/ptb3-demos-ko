# PsychDataPixx('Open') — DataPixx 장치 연결 열기

기본 설정으로 VPixx DataPixx 장치 연결을 엽니다.

## 자주 쓰는 예시

```matlab
PsychDataPixx('Open');
% 실험 제어 및 타임스탬프 기록 수행
PsychDataPixx('Close');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(인자 없음)* | 추가 인자 없이 기본 설정으로 장치 연결을 엶 | — |

## 주의할 점

- 다른 모든 `PsychDataPixx` 명령(`SetDummyMode` 제외)보다 먼저 호출해야 합니다.
- 이미 연결이 열려 있는 상태에서 다시 호출하면 중복 초기화 없이 거의 아무 작업도 하지 않습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychDataPixx](https://psychtoolbox.org/docs/PsychDataPixx) · 확인: 2026-12-25 · 관련: [PsychDataPixx](PsychDataPixx.md), [PsychDataPixx('Close')](PsychDataPixx-Close.md), [PsychDataPixx('SetDummyMode')](PsychDataPixx-SetDummyMode.md)</sub>
