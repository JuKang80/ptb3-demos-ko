# PsychPowerMate('WaitRotate') — 노브 회전 대기

PowerMate 다이얼 노브가 회전할 때까지 대기한 뒤 회전 시점의 `GetSecs` 타임스탬프를 반환하는 명령입니다.

## 자주 쓰는 예시

```matlab
rotateTime = PsychPowerMate('WaitRotate', handle, GetSecs + 5);  % 최대 5초간 노브 회전 대기
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `handle` | `PsychPowerMate('Open')`으로 연 PowerMate 장치 핸들 | 필수 |
| `untilTime` | 대기 마감 시각(`GetSecs` 기준 초) | `inf` (무제한 대기) |

## 주의할 점

- `untilTime`을 지정하지 않으면 노브가 움직일 때까지 무한정 대기합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychPowerMate](https://psychtoolbox.org/docs/PsychPowerMate) · 확인: 2026-12-25 · 관련: [PsychPowerMate](PsychPowerMate.md), [PsychPowerMate('WaitButton')](PsychPowerMate-WaitButton.md), [PsychPowerMate('Get')](PsychPowerMate-Get.md)</sub>
