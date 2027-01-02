# CedrusResponseBox('GetBaseTimer') — 반응 박스 기본 타이머 조회

반응 박스의 내장 기본 타이머 시각과 이를 `GetSecs` 기준으로 환산한 타임스탬프를 조회하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
timerEvt = CedrusResponseBox('GetBaseTimer', boxHandle);
clockDiff = timerEvt.ptbreceivetime - timerEvt.ptbtime;  % 수신 시각과 변환 시각 차이 점검
samples = CedrusResponseBox('GetBaseTimer', boxHandle, 10);  % 10회 반복 측정(셀 배열)
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `handle` | `CedrusResponseBox('Open')`이 반환한 반응 박스 핸들 | 필수 |
| `nSamples` | 반복 측정 횟수(`2` 이상이면 `nSamples` 길이의 셀 배열 반환) | `1` |

## 주의할 점

- 반환 구조체에는 `basetimer`(초 단위, ms 해상도), `ptbreceivetime`(수신 시점 `GetSecs`), 변환 가능 시 `ptbtime`(`GetSecs` 환산 시각)이 담깁니다.
- `ptbreceivetime`과 `ptbtime`의 차이가 크면 시리얼 연결 타이밍 문제나 시계 드리프트가 발생한 상태이므로 반응시간 측정을 점검합니다.
- 타이머 조회 직전에 큐에 대기 중이던 모든 버튼 이벤트가 자동으로 삭제됩니다.

---
<sub>출처: [psychtoolbox.org/docs/CedrusResponseBox](https://psychtoolbox.org/docs/CedrusResponseBox) · 확인: 2026-12-25 · 관련: [CedrusResponseBox](CedrusResponseBox.md), [CedrusResponseBox('GetBoxTimerSlope')](CedrusResponseBox-GetBoxTimerSlope.md), [CedrusResponseBox('RoundTripTest')](CedrusResponseBox-RoundTripTest.md)</sub>
