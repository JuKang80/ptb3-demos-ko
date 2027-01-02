# PsychOpenXRCore('Stop') — 사용자 스크립트 구동 머리 추적 중지

OpenXR 장치에서 사용자 스크립트가 구동하는 머리 위치·방향 추적 동작을 중지합니다.

## 자주 쓰는 예시

```matlab
PsychOpenXRCore('Stop', openxrPtr);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `openxrPtr` | OpenXR 장치 핸들 | 필수 |

## 주의할 점

- 애니메이션 루프가 멈추거나 느려져 `GetTrackingState`(`PsychVRHMD('PrepareRender')`)를 계속 호출하지 않을 때 호출해 드라이버에 알립니다.
- 이 상태에서 드라이버는 하드웨어·OpenXR 런타임·OS 구성이 허용하는 범위 내에서 안정적인 화면 유지를 자체적으로 시도하지만, 실제 결과는 환경마다 다를 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOpenXRCore-Stop](https://psychtoolbox.org/docs/PsychOpenXRCore-Stop) · 확인: 2026-12-24 · 관련: [PsychOpenXRCore](PsychOpenXRCore.md), [PsychOpenXRCore('Start')](PsychOpenXRCore-Start.md), [PsychOpenXRCore('GetTrackingState')](PsychOpenXRCore-GetTrackingState.md), [PsychVRHMD('PrepareRender')](PsychVRHMD-PrepareRender.md)</sub>
