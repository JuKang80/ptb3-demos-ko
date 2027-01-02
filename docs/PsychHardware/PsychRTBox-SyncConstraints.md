# PsychRTBox('SyncConstraints') — 시계 동기화 허용 오차·시간 제약 설정

`PsychRTBox('SyncClocks')`가 허용할 최대 소요 시간, 조기 종료 기준, 최소 요구 정밀도 및 동기화 알고리즘을 설정하고 이전 설정을 반환하는 명령입니다.

## 자주 쓰는 예시

```matlab
[oldMax, oldGood, oldReq, oldMethod] = PsychRTBox('SyncConstraints', 0.5, 0.0005, 0.0013, 1);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `maxDurationSecs` | 동기화 시도 최대 제한 시간(초) | `0.5` |
| `goodEnoughSecs` | 이 오차(초) 이하에 도달하면 조기 종료(`0`이면 제한 시간 끝까지 수행) | `0` |
| `requiredSecs` | 보정에 허용할 샘플의 최대 불확실성(초, 미달 시 오류) | `0.0013` (1.3 ms) |
| `syncMethod` | 동기화 방식(`0`=prewrite, `1`=postwrite, `2`=average) | `1` |

## 주의할 점

- `maxDurationSecs` 안에 `requiredSecs` 이하 정밀도 샘플을 하나도 얻지 못하면 `'SyncClocks'`가 오류로 중단되어 타이밍 이상을 알립니다.
- 세 가지 `syncMethod` 모두 반환 신뢰 구간 내에서 1 ms 미만 정밀도를 제공하며, 기본값은 테스트 성능이 우수한 `1`(postwrite sync)입니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychRTBox](https://psychtoolbox.org/docs/PsychRTBox) · 확인: 2026-12-24 · 관련: [PsychRTBox](PsychRTBox.md), [PsychRTBox('SyncClocks')](PsychRTBox-SyncClocks.md), [PsychRTBox('ClockRatio')](PsychRTBox-ClockRatio.md)</sub>
