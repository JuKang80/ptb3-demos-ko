# PsychPowerMate('Close') — PowerMate 닫기

`PsychPowerMate('Open')`으로 연 Griffin PowerMate USB 다이얼 장치 연결을 닫습니다.

## 자주 쓰는 예시

```matlab
PsychPowerMate('Close', handle);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `handle` | `PsychPowerMate('Open')`으로 얻은 PowerMate 장치 핸들 | 필수 |

## 주의할 점

- 실험 종료나 예외 발생 시 장치 점유가 남지 않도록 정리 블록(`onCleanup` 또는 `try-catch`)에서 반드시 닫아 줍니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychPowerMate](https://psychtoolbox.org/docs/PsychPowerMate) · 확인: 2026-12-25 · 관련: [PsychPowerMate](PsychPowerMate.md), [PsychPowerMate('Open')](PsychPowerMate-Open.md), [PsychPowerMate('List')](PsychPowerMate-List.md)</sub>
