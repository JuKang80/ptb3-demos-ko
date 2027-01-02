# PsychRTBox('BoxsecsToGetsecs') — 박스 타임스탬프를 GetSecs 시간으로 변환

RTBox 내부 시계 기준 타임스탬프 벡터를 세션 전체의 동기화 정보를 바탕으로 호스트 `GetSecs` 시간으로 사후 변환하고 추정 오차(`Stddev`)를 반환하는 명령입니다.

## 자주 쓰는 예시

```matlab
[hostTimes, stdDev] = PsychRTBox('BoxsecsToGetsecs', boxHandle, boxTimes);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `handle` | RTBox 장치 핸들 | 열린 단일 박스 사용 |
| `boxTimes` | `PsychRTBox('BoxSecs')` 등으로 수집한 박스 시계 타임스탬프 벡터 | 필수 |

## 주의할 점

- 실험 세션 전체에 누적된 시계 동기화 정보를 모두 반영해 최적 매핑을 계산하므로 드리프트 오차가 가장 적습니다.
- 세션이 끝난 뒤 일괄 호출해야 최대 정확도를 얻을 수 있으므로, 실험 중에는 원본 `boxTimes` 벡터를 별도로 보관해야 합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychRTBox](https://psychtoolbox.org/docs/PsychRTBox) · 확인: 2026-12-24 · 관련: [PsychRTBox](PsychRTBox.md), [PsychRTBox('BoxSecs')](PsychRTBox-BoxSecs.md), [PsychRTBox('ClockRatio')](PsychRTBox-ClockRatio.md), [PsychRTBox('SyncClocks')](PsychRTBox-SyncClocks.md)</sub>
