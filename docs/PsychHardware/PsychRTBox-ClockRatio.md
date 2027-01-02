# PsychRTBox('ClockRatio') — 호스트·박스 시계 드리프트 보정

호스트 `GetSecs` 시계와 RTBox 내부 시계의 속도 차이(`clockRatio`)를 측정·보정하여 이후 타임스탬프 계산에 자동 반영하는 명령입니다.

## 자주 쓰는 예시

```matlab
clockRatio = PsychRTBox('ClockRatio', boxHandle, 30);  % 최대 30초간 시계 드리프트 보정
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `handle` | RTBox 장치 핸들 | 열린 단일 박스 사용 |
| `durationSecs` | 시계 드리프트 측정 최대 시간(초) | `60` |

## 주의할 점

- `clockRatio`는 박스 시계 1초당 흐르는 `GetSecs` 초 수이며 이상값은 `1`입니다(예: `1.000009`는 초당 9 µs 드리프트).
- 장시간 실험에서는 작은 측정 오차가 누적되므로 블록 휴식마다 재보정하거나, 시행마다 `'SyncClocks'`를 호출하거나, `'BoxSecs'`로 수집 후 세션 끝에 `'BoxsecsToGetsecs'`로 변환하는 전략을 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychRTBox](https://psychtoolbox.org/docs/PsychRTBox) · 확인: 2026-12-24 · 관련: [PsychRTBox](PsychRTBox.md), [PsychRTBox('SyncClocks')](PsychRTBox-SyncClocks.md), [PsychRTBox('BoxsecsToGetsecs')](PsychRTBox-BoxsecsToGetsecs.md)</sub>
