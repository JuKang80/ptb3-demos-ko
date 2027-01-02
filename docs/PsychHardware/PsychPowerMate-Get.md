# PsychPowerMate('Get') — 버튼·다이얼 위치 폴링

Griffin PowerMate의 현재 버튼 눌림 상태와 회전 노브(다이얼) 위치를 즉시 폴링해 반환하는 명령입니다.

## 자주 쓰는 예시

```matlab
[button, dialPos] = PsychPowerMate('Get', handle);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `handle` | `PsychPowerMate('Open')`으로 연 PowerMate 장치 핸들 | 필수 |

## 주의할 점

- 반환값 `button`은 `1`(눌림) 또는 `0`(놓임)이며, `dialPos`는 기준 0점이 없어 회전 방향에 따라 무한히 증감합니다.
- macOS와 Windows에서는 내부 버퍼가 작아 위치 손실을 막으려면 루프 안에서 `'Get'`을 자주 호출해야 합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychPowerMate](https://psychtoolbox.org/docs/PsychPowerMate) · 확인: 2026-12-25 · 관련: [PsychPowerMate](PsychPowerMate.md), [PsychPowerMate('Open')](PsychPowerMate-Open.md), [PsychPowerMate('WaitButton')](PsychPowerMate-WaitButton.md), [PsychPowerMate('WaitRotate')](PsychPowerMate-WaitRotate.md)</sub>
