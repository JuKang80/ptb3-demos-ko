# DatapixxAudioKey('AutoTriggerLevel') — 오디오 트리거 수준 자동 설정

오디오 캡처 시작 직후의 침묵 구간 잡음을 측정해 음성 시작 타임스탬프용 트리거 임계 수준을 자동으로 설정합니다.

## 자주 쓰는 예시

```matlab
DatapixxAudioKey('Open');
DatapixxAudioKey('AutoTriggerLevel', 1.5);   % 시작 후 1.5초 침묵 구간 기준 자동 설정
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `silenceSecs` | 캡처 시작 직후 실제 신호 없이 배경 잡음만 녹음되는 침묵 구간의 최소 길이(초, 예: `1.5`) | 필수 |

## 주의할 점

- 침묵 구간에서 측정된 최대 샘플보다 10% 높은 값을 트리거 임계 수준으로 자동 계산하며, 이후 `DatapixxAudioKey('TriggerLevel')`로 직접 설정한 것과 동일하게 적용됩니다.
- `silenceSecs` 동안 실제 음성이나 신호가 섞이면 임계값이 과도하게 높아질 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/DatapixxAudioKey](https://psychtoolbox.org/docs/DatapixxAudioKey) · 확인: 2026-12-25 · 관련: [DatapixxAudioKey](DatapixxAudioKey.md), [DatapixxAudioKey('TriggerLevel')](DatapixxAudioKey-TriggerLevel.md), [DatapixxAudioKey('GetResponse')](DatapixxAudioKey-GetResponse.md)</sub>
