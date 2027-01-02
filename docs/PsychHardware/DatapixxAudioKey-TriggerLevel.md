# DatapixxAudioKey('TriggerLevel') — 오디오 시작 트리거 수준 조회·설정

`DatapixxAudioKey('GetResponse')`가 음성 반응 시작 시점을 판정할 때 쓰는 음량 임계 수준을 조회하거나 변경합니다.

## 자주 쓰는 예시

```matlab
oldLevel = DatapixxAudioKey('TriggerLevel', 0.15);   % 최대 신호의 15%로 임계값 설정
currentLevel = DatapixxAudioKey('TriggerLevel');     % 현재 임계값 조회
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `newLevel` | 새로 설정할 트리거 임계 수준(`0`~`1` 범위, 기본값 `0.1`=최대 신호의 10%) | 현재 값만 조회 |
| `oldLevel` *(반환)* | 변경 전(또는 현재) 트리거 임계 수준 | — |

## 주의할 점

- 주변 소음 수준이 일정하지 않을 때는 침묵 구간에서 임계값을 자동 계산하는 `DatapixxAudioKey('AutoTriggerLevel')`을 함께 활용합니다.

---
<sub>출처: [psychtoolbox.org/docs/DatapixxAudioKey](https://psychtoolbox.org/docs/DatapixxAudioKey) · 확인: 2026-12-25 · 관련: [DatapixxAudioKey](DatapixxAudioKey.md), [DatapixxAudioKey('AutoTriggerLevel')](DatapixxAudioKey-AutoTriggerLevel.md), [DatapixxAudioKey('GetResponse')](DatapixxAudioKey-GetResponse.md)</sub>
