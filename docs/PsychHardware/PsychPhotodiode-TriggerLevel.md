# PsychPhotodiode('TriggerLevel') — 트리거 임계 수준 조회·설정

포토다이오드 신호의 시작 시점 타임스탬프를 판정하는 트리거 임계 수준을 조회하거나 새로 설정합니다.

## 자주 쓰는 예시

```matlab
oldLevel = PsychPhotodiode('TriggerLevel', pdiode);
PsychPhotodiode('TriggerLevel', pdiode, 0.25);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `pdiode` | `PsychPhotodiode('Open')`으로 연 포토다이오드 핸들 | 필수 |
| `newLevel` | 새 트리거 임계 수준(`0`~`1` 범위; 기본값 `0.1`은 최대 신호 강도의 10%) | 현재 수준 조회만 수행 |
| `oldLevel` *(반환)* | 변경 전 현재 트리거 임계 수준 | — |

## 주의할 점

- 환경 밝기와 포토다이오드 특성에 따라 적정 임계값이 크게 달라지므로, 수동으로 `newLevel`을 지정하기보다 `PsychPhotodiode('CalibrateTriggerLevel')`로 자동 보정하는 편이 안정적입니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychPhotodiode](https://psychtoolbox.org/docs/PsychPhotodiode) · 확인: 2026-12-25 · 관련: [PsychPhotodiode](PsychPhotodiode.md), [PsychPhotodiode('CalibrateTriggerLevel')](PsychPhotodiode-CalibrateTriggerLevel.md), [PsychPhotodiode('WaitSignal')](PsychPhotodiode-WaitSignal.md)</sub>
