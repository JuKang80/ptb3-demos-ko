# PsychOpenXRCore('PresenterThreadEnable') — 비동기 백그라운드 프레젠터 스레드 켜기·끄기

OpenXR 장치의 시각 갱신 루프를 백그라운드에서 독립적으로 구동하는 비동기 프레젠터 스레드 사용 여부를 조회하거나 설정합니다.

## 자주 쓰는 예시

```matlab
oldEnable = PsychOpenXRCore('PresenterThreadEnable', openxrPtr);
PsychOpenXRCore('PresenterThreadEnable', openxrPtr, 1);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `openxrPtr` | OpenXR 장치 핸들 | 필수 |
| `enableThread` | `0`=스레드 끄고 스크립트 동기 방식 사용, `1`=백그라운드 시각 갱신 스레드 켜기 | 현재 설정 조회만 수행 |
| `oldEnable` *(반환)* | 변경 전 스레드 활성 상태(`0` 또는 `1`) | — |

## 주의할 점

- 스크립트가 추적·렌더링·표시 루프를 돌리지 않거나 느리게 돌릴 때, 또는 일부 OpenXR 런타임에서 시간 지정 표시와 합리적인 onset 타임스탬핑이 필요할 때 사용합니다.
- 성능 면에서는 불리할 수 있으므로 런타임이 요구하지 않는다면 가급적 비활성화(`0`) 상태를 유지합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOpenXRCore-PresenterThreadEnable](https://psychtoolbox.org/docs/PsychOpenXRCore-PresenterThreadEnable) · 확인: 2026-12-24 · 관련: [PsychOpenXRCore](PsychOpenXRCore.md), [PsychOpenXRCore('Start')](PsychOpenXRCore-Start.md), [PsychOpenXRCore('Stop')](PsychOpenXRCore-Stop.md), [PsychOpenXRCore('GetTrackingState')](PsychOpenXRCore-GetTrackingState.md), [PsychOpenXRCore('NeedLocateForProjectionLayers')](PsychOpenXRCore-NeedLocateForProjectionLayers.md)</sub>
