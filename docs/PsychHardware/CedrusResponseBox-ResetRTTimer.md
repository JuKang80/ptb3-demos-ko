# CedrusResponseBox('ResetRTTimer') — 반응시간 타이머 0으로 리셋

반응 박스 내부의 반응시간(RT) 타이머를 `0`으로 초기화하고, 리셋 명령을 보낸 시점의 `GetSecs` 추정 시각을 반환하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
resetTime = CedrusResponseBox('ResetRTTimer', boxHandle);  % 자극 제시 직후 RT 타이머 0으로 리셋
evt = CedrusResponseBox('WaitButtonPress', boxHandle);
reactionTime = evt.rawtime;
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `handle` | `CedrusResponseBox('Open')`이 반환한 반응 박스 핸들 | 필수 |

## 주의할 점

- `evt.ptbtime`으로 반응시간을 계산할 때는 이 명령을 호출할 필요가 없으며, `evt.rawtime`의 기준점(0초)을 직접 맞출 때만 사용합니다.
- 리셋 명령 전송 시 발생하는 시리얼 통신 지연을 정밀하게 측정할 수 없어 소프트웨어 리셋 방식은 타이밍 정밀도가 떨어질 수 있습니다.
- 리셋 직전에 큐에 대기 중이던 모든 버튼 이벤트가 자동으로 삭제됩니다.

---
<sub>출처: [psychtoolbox.org/docs/CedrusResponseBox](https://psychtoolbox.org/docs/CedrusResponseBox) · 확인: 2026-12-25 · 관련: [CedrusResponseBox](CedrusResponseBox.md), [CedrusResponseBox('GetButtons')](CedrusResponseBox-GetButtons.md), [CedrusResponseBox('GetBaseTimer')](CedrusResponseBox-GetBaseTimer.md)</sub>
