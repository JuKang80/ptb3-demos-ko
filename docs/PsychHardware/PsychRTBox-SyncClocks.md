# PsychRTBox('SyncClocks') — 호스트·박스 시계 동기화

호스트 컴퓨터(`GetSecs`)와 RTBox 내부 시계를 동기화하고 동기화 시점과 정확도 상한(`syncResult`) 및 현재 `clockRatio`를 반환하는 명령입니다.

## 자주 쓰는 예시

```matlab
[syncResult, clockRatio] = PsychRTBox('SyncClocks', boxHandle);
maxErrorSecs = syncResult(3);  % 동기화 오차 상한(초)
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `handle` | RTBox 장치 핸들 | 열린 단일 박스 사용 |

## 주의할 점

- `syncResult`는 `[호스트 GetSecs 시각, 박스 시각, 정확도 신뢰 구간(초)]` 3원소 벡터이며, 정상 시스템에서는 0.3~1 ms 수준이고 2 ms를 넘으면 시스템 설정 점검이 필요합니다.
- 호출당 약 0.5~1초가 걸리므로 큰 블록 시작 전이나 고정밀 시행 전에 실행하며, 기본 제약(0.5초 내 오차 1.3 ms 이하)을 만족하지 못하면 오류로 중단됩니다(제약 변경은 `'SyncConstraints'`).

---
<sub>출처: [psychtoolbox.org/docs/PsychRTBox](https://psychtoolbox.org/docs/PsychRTBox) · 확인: 2026-12-24 · 관련: [PsychRTBox](PsychRTBox.md), [PsychRTBox('SyncConstraints')](PsychRTBox-SyncConstraints.md), [PsychRTBox('ClockRatio')](PsychRTBox-ClockRatio.md)</sub>
