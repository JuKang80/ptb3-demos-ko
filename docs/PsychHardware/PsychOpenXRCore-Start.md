# PsychOpenXRCore('Start') — 사용자 스크립트 구동 머리 추적 시작

OpenXR 장치에서 사용자 스크립트가 직접 구동하는 머리 위치·방향 추적 동작을 시작합니다.

## 자주 쓰는 예시

```matlab
PsychOpenXRCore('Start', openxrPtr);
% 애니메이션 루프에서 GetTrackingState 또는 PsychVRHMD('PrepareRender') 호출
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `openxrPtr` | OpenXR 장치 핸들 | 필수 |

## 주의할 점

- 드라이버는 스크립트가 빠른 애니메이션 루프 안에서 `GetTrackingState`(또는 `PsychVRHMD('PrepareRender')`)를 꾸준히 호출해 추적을 갱신한다고 가정합니다.
- 애니메이션 루프가 너무 느리거나 멈추고 추적 갱신을 건너뛰면 화면 떨림(judder)과 끊김이 발생할 수 있으므로, 루프를 멈출 때는 `PsychOpenXRCore('Stop')`을 호출합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOpenXRCore-Start](https://psychtoolbox.org/docs/PsychOpenXRCore-Start) · 확인: 2026-12-24 · 관련: [PsychOpenXRCore](PsychOpenXRCore.md), [PsychOpenXRCore('Stop')](PsychOpenXRCore-Stop.md), [PsychOpenXRCore('GetTrackingState')](PsychOpenXRCore-GetTrackingState.md), [PsychVRHMD('PrepareRender')](PsychVRHMD-PrepareRender.md)</sub>
