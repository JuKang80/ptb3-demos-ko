# PsychOpenXRCore('NeedLocateForProjectionLayers') — 프로젝션 레이어 추적 갱신 필요 여부 지정

OpenXR 프로젝션 레이어가 안정적으로 유지되기 위해 지속적인 추적 갱신 루프가 필요한지 조회하거나 설정합니다.

## 자주 쓰는 예시

```matlab
oldNeed = PsychOpenXRCore('NeedLocateForProjectionLayers', openxrPtr);
PsychOpenXRCore('NeedLocateForProjectionLayers', openxrPtr, 1);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `openxrPtr` | OpenXR 장치 핸들 | 필수 |
| `needLocate` | `0`=추적 루프 없이도 배치 안정, `1`=지속적인 추적 루프 필요 | 현재 설정 조회만 수행 |
| `oldNeed` *(반환)* | 변경 전 현재 설정(`0` 또는 `1`) | — |

## 주의할 점

- `needLocate = 1`이 필요한 런타임에서 추적 루프가 멈추면 지터(jitter), 끊김, 잘못된 배치, 시간 초과 경고가 발생할 수 있습니다.
- `needLocate = 1`인 상태에서 스크립트가 `GetTrackingState`(보통 `PsychVRHMD('PrepareRender')` 경유)로 빠른 활성 추적을 수행하지 않을 때는 멀티스레드 표시(`PresenterThreadEnable`)도 함께 활성화해야 합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOpenXRCore-NeedLocateForProjectionLayers](https://psychtoolbox.org/docs/PsychOpenXRCore-NeedLocateForProjectionLayers) · 확인: 2026-12-24 · 관련: [PsychOpenXRCore](PsychOpenXRCore.md), [PsychOpenXRCore('Start')](PsychOpenXRCore-Start.md), [PsychOpenXRCore('Stop')](PsychOpenXRCore-Stop.md), [PsychOpenXRCore('GetTrackingState')](PsychOpenXRCore-GetTrackingState.md), [PsychOpenXRCore('PresenterThreadEnable')](PsychOpenXRCore-PresenterThreadEnable.md)</sub>
