# PsychDataPixx('SetDummyMode') — 더미 모드 전환

실제 DataPixx 하드웨어 없이도 시뮬레이션 모드로 스크립트를 개발·디버깅할 수 있도록 더미 모드를 켜거나 끕니다.

## 자주 쓰는 예시

```matlab
oldMode = PsychDataPixx('SetDummyMode', 1);   % 장치 없이 더미 모드로 개발
PsychDataPixx('Open');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `mode` | `1`=더미 모드 활성화, `0`=실제 하드웨어 정상 모드 | 현재 모드 조회만 수행 |
| `oldmode` *(반환)* | 변경 전 더미 모드 설정값 | — |

## 주의할 점

- 정상적으로 작동하려면 반드시 `PsychDataPixx('Open')`을 포함한 다른 모든 `PsychDataPixx` 명령보다 먼저 호출해야 합니다.
- 더미 모드는 기본 개발·디버깅에 그럴듯한 시뮬레이션 값을 반환하지만, 실제 실험 타이밍과 출력 검증은 하드웨어 연결 상태에서 수행해야 합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychDataPixx](https://psychtoolbox.org/docs/PsychDataPixx) · 확인: 2026-12-25 · 관련: [PsychDataPixx](PsychDataPixx.md), [PsychDataPixx('Open')](PsychDataPixx-Open.md), [PsychDataPixx('Close')](PsychDataPixx-Close.md)</sub>
