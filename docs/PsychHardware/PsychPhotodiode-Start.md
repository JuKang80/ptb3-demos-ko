# PsychPhotodiode('Start') — 오디오 캡처 즉시 시작

포토다이오드 신호 녹음을 시스템이 허용하는 최소 지연으로 즉시 시작하고 시작 시각을 반환합니다.

## 자주 쓰는 예시

```matlab
startTime = PsychPhotodiode('Start', pdiode, 5);   % 최대 5초 동안 캡처
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `pdiode` | `PsychPhotodiode('Open')`으로 연 포토다이오드 핸들 | 필수 |
| `maxDurationSecs` | 캡처 최대 지속 시간(초; 도달 시 자동 정지) | `3` |
| `startTime` *(반환)* | 캡처가 실제 시작됐거나 시작될 예정인 시점의 타임스탬프(초) | — |

## 주의할 점

- `PsychPhotodiode('WaitSignal')`을 호출하기 전에 반드시 먼저 `Start`로 캡처를 시작해야 합니다.
- 지정한 `maxDurationSecs`가 지나면 캡처가 자동으로 멈추므로, 자극 제시와 신호 검출까지의 최대 예상 시간보다 넉넉하게 설정합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychPhotodiode](https://psychtoolbox.org/docs/PsychPhotodiode) · 확인: 2026-12-25 · 관련: [PsychPhotodiode](PsychPhotodiode.md), [PsychPhotodiode('Open')](PsychPhotodiode-Open.md), [PsychPhotodiode('WaitSignal')](PsychPhotodiode-WaitSignal.md), [PsychPhotodiode('Stop')](PsychPhotodiode-Stop.md)</sub>
