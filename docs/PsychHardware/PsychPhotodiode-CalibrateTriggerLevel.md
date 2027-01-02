# PsychPhotodiode('CalibrateTriggerLevel') — 트리거 임계 수준 자동 보정

포토다이오드에서 3초씩 신호를 측정해 시각 자극 시작 시점 감지용 트리거 임계 수준을 자동으로 계산하고 적용합니다.

## 자주 쓰는 예시

```matlab
newLevel = PsychPhotodiode('CalibrateTriggerLevel', pdiode, window);        % 검정·흰색 3초씩 자동 보정
newLevel = PsychPhotodiode('CalibrateTriggerLevel', pdiode, [], 20);        % 어두운 화면 기준 20배 설정
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `pdiode` | `PsychPhotodiode('Open')`으로 연 포토다이오드 핸들 | 필수 |
| `window` | 검정·흰색 보정 화면을 표시할 온스크린 창 핸들 | 현재 어두운 배경 화면을 3초 측정하는 모드 사용 |
| `triggerMult` | `window` 생략 시 어두운 최대 샘플의 배수, `window` 지정 시 어두운·밝은 최대 신호의 가중 평균 가중치(`0.0`~`1.0`) | `window` 생략 시 `20`, 지정 시 `0.5` |
| `newLevel` *(반환)* | 자동 계산되어 적용된 새 트리거 임계 수준 | — |

## 주의할 점

- `window`를 지정하면 창을 검정 3초, 흰색 3초로 전환한 뒤 다시 어둡게 돌려놓으며, 어두운 최대값과 흰색 최대값의 가중 평균으로 임계 수준을 정합니다.
- `window`를 생략할 때는 포토다이오드가 검은색·배경색의 대기 화면을 향하고 있어야 올바른 기준값이 계산됩니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychPhotodiode](https://psychtoolbox.org/docs/PsychPhotodiode) · 확인: 2026-12-25 · 관련: [PsychPhotodiode](PsychPhotodiode.md), [PsychPhotodiode('TriggerLevel')](PsychPhotodiode-TriggerLevel.md), [PsychPhotodiode('WaitSignal')](PsychPhotodiode-WaitSignal.md)</sub>
