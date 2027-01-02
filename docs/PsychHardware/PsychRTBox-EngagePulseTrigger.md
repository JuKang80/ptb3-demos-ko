# PsychRTBox('EngagePulseTrigger') — 전자 펄스 트리거 원샷 수신 대기

RTBox의 외부 전자 펄스 트리거 입력을 1회(one-shot) 수신 상태로 무장하여 첫 펄스를 받은 뒤 자동 비활성화되게 하는 명령입니다.

## 자주 쓰는 예시

```matlab
sendTime = PsychRTBox('EngagePulseTrigger', boxHandle);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `handle` | RTBox 장치 핸들 | 열린 단일 박스 사용 |

## 주의할 점

- 요청 제출 직후 바로 반환되며 실제 트리거 활성화까지 최대 약 5 ms 지연될 수 있습니다.
- 시행 도중 트리거를 다시 걸 때 사용하며, `'Enable'`로 미리 켜 두었다면 `'Start'`/`'Clear'` 호출 시 자동으로 재활성화됩니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychRTBox](https://psychtoolbox.org/docs/PsychRTBox) · 확인: 2026-12-25 · 관련: [PsychRTBox](PsychRTBox.md), [PsychRTBox('Enable')](PsychRTBox-Enable.md), [PsychRTBox('EngageLightTrigger')](PsychRTBox-EngageLightTrigger.md), [PsychRTBox('EngageTRTrigger')](PsychRTBox-EngageTRTrigger.md)</sub>
