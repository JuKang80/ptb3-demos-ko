# PsychPortAudio('LatencyBias') — 오디오 지연 바이어스 설정·조회

> 📘 원문 번역본: [PsychPortAudio('LatencyBias') — 원문 충실 번역](../../docs-full-ko/PsychSound/PsychPortAudio-LatencyBias.md)

오디오 장치 `pahandle`의 지연 바이어스를 초 단위 `biasSecs`로 설정하고 이전 바이어스 값 `oldBias`를 반환합니다. 내부 예상 지연 계산이 실측과 어긋날 때 타이밍을 보정합니다.

## 자주 쓰는 예시

```matlab
oldBias = PsychPortAudio('LatencyBias', pahandle, 0.005); % 지연 바이어스를 5ms로 보정
currentBias = PsychPortAudio('LatencyBias', pahandle);    % 현재 설정된 바이어스 조회
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `pahandle` | 지연 바이어스를 설정·조회할 오디오 장치 핸들 | 필수 |
| `biasSecs` | 예상 지연에 더할 보정 바이어스(초) | 현재 값만 조회 |

## 주의할 점

- 장치가 열린 상태에서만 적용되며 장치를 다시 열 때마다 `0`으로 초기화됩니다.
- 재생 또는 캡처 중 하나만 쓰는 단방향(simplex) 모드에서는 해당 방향에 적용되지만, 동시 캡처·재생(full-duplex) 모드에서는 재생 타이밍과 타임스탬프에만 적용되고 캡처에는 적용되지 않습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychPortAudio-LatencyBias](https://psychtoolbox.org/docs/PsychPortAudio-LatencyBias) · 확인: 2026-12-22 · 관련: [Open](PsychPortAudio-Open.md), [GetStatus](PsychPortAudio-GetStatus.md), [GetDeviceSettings](PsychPortAudio-GetDeviceSettings.md)</sub>
