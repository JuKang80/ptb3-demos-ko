# PsychRTBox('EngageLightTrigger') — 빛 트리거 원샷 수신 대기

RTBox의 포토다이오드 빛 트리거 입력을 1회(one-shot) 수신 상태로 즉시 무장하고, 첫 빛 펄스를 감지하면 자동으로 비활성화되게 하는 명령입니다.

## 자주 쓰는 예시

```matlab
sendTime = PsychRTBox('EngageLightTrigger', boxHandle);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `handle` | RTBox 장치 핸들 | 열린 단일 박스 사용 |

## 주의할 점

- 요청을 보낸 직후 즉시 반환되며 실제 하드웨어 활성화까지 최악 5 ms가 걸릴 수 있습니다(완료까지 대기하려면 `PsychRTBox('Enable', boxHandle, 'lighton')` 사용).
- CRT 모니터처럼 주사율마다 반복되는 광신호에서 자극 시작 첫 펄스만 잡기 위해 1회 수신 후 자동 비활성화됩니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychRTBox](https://psychtoolbox.org/docs/PsychRTBox) · 확인: 2026-12-25 · 관련: [PsychRTBox](PsychRTBox.md), [PsychRTBox('Enable')](PsychRTBox-Enable.md), [PsychRTBox('EngagePulseTrigger')](PsychRTBox-EngagePulseTrigger.md), [PsychRTBox('EngageTRTrigger')](PsychRTBox-EngageTRTrigger.md)</sub>
