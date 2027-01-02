# CedrusResponseBox('GetBoxTimerSlope') — 박스·컴퓨터 시계 드리프트 비율 계산

반응 박스 시계와 컴퓨터 `GetSecs` 시계 사이의 진행 속도 비율(드리프트 기울기)을 계산하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
boxHandle = CedrusResponseBox('Open', 'COM3');
WaitSecs(10);                                              % 경과 시간이 길수록 정확도 향상
timerSlope = CedrusResponseBox('GetBoxTimerSlope', boxHandle);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `handle` | `CedrusResponseBox('Open')`이 반환한 반응 박스 핸들 | 필수 |

## 주의할 점

- 반환값 `slope`는 박스 시간으로 1초가 지날 때 컴퓨터 `GetSecs` 시간으로 몇 초가 흐르는지를 나타냅니다.
- `CedrusResponseBox('Open')` 시점에 기록한 기준 타임스탬프와 현재 타임스탬프의 비율로 계산하므로, `Open` 이후 충분히 시간이 지난 뒤 호출할수록 드리프트 추정치가 정확해집니다.

---
<sub>출처: [psychtoolbox.org/docs/CedrusResponseBox](https://psychtoolbox.org/docs/CedrusResponseBox) · 확인: 2026-12-25 · 관련: [CedrusResponseBox](CedrusResponseBox.md), [CedrusResponseBox('GetBaseTimer')](CedrusResponseBox-GetBaseTimer.md), [CedrusResponseBox('Open')](CedrusResponseBox-Open.md)</sub>
