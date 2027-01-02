# PsychPowerMate('WaitButton') — 버튼 누름·놓임 대기

PowerMate 버튼이 눌리거나 놓일 때까지 대기한 뒤 해당 이벤트의 `GetSecs` 타임스탬프를 반환하는 명령입니다.

## 자주 쓰는 예시

```matlab
pressTime = PsychPowerMate('WaitButton', handle, 1, GetSecs + 5);  % 최대 5초간 버튼 누름 대기
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `handle` | `PsychPowerMate('Open')`으로 연 PowerMate 장치 핸들 | 필수 |
| `waitforbuttonpress` | `1`(또는 0이 아닌 값)=버튼 누름 대기, `0`=버튼 놓임 대기 | `1` |
| `untilTime` | 대기 마감 시각(`GetSecs` 기준 초) | `inf` (무제한 대기) |

## 주의할 점

- `untilTime`을 생략하면 버튼 이벤트가 발생할 때까지 무한정 대기하므로, 실험 응답 창에는 제한 시각을 함께 지정하는 것이 안전합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychPowerMate](https://psychtoolbox.org/docs/PsychPowerMate) · 확인: 2026-12-25 · 관련: [PsychPowerMate](PsychPowerMate.md), [PsychPowerMate('WaitRotate')](PsychPowerMate-WaitRotate.md), [PsychPowerMate('Get')](PsychPowerMate-Get.md)</sub>
