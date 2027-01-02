# PsychRTBox('EngageTRTrigger') — 스캐너 TR 트리거 원샷 수신 대기

RTBox의 fMRI 스캐너 TR 트리거 입력을 1회(one-shot) 수신 상태로 무장하여 첫 TR 신호를 감지한 뒤 자동 비활성화되게 하는 명령입니다.

## 자주 쓰는 예시

```matlab
sendTime = PsychRTBox('EngageTRTrigger', boxHandle);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `handle` | RTBox 장치 핸들 | 열린 단일 박스 사용 |

## 주의할 점

- 요청 제출 직후 즉시 반환되며 실제 하드웨어 활성화까지 최악 5 ms가 걸릴 수 있습니다.
- 1회 수신 후 자동 비활성화되며, `'Enable'`로 켜 둔 경우 `'Start'`나 `'Clear'` 호출마다 다시 무장됩니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychRTBox](https://psychtoolbox.org/docs/PsychRTBox) · 확인: 2026-12-25 · 관련: [PsychRTBox](PsychRTBox.md), [PsychRTBox('Enable')](PsychRTBox-Enable.md), [PsychRTBox('EngageLightTrigger')](PsychRTBox-EngageLightTrigger.md), [PsychRTBox('EngagePulseTrigger')](PsychRTBox-EngagePulseTrigger.md)</sub>
