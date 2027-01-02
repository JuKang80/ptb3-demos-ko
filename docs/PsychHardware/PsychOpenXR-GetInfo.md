# PsychOpenXR('GetInfo') — OpenXR 장치 정보 및 기능 지원 여부 조회

열려 있는 OpenXR 장치의 핸들·모델명과 컨트롤러·핸드 트래킹·햅틱·시선 추적·관절 손 추적 지원 여부를 구조체로 반환합니다.

## 자주 쓰는 예시

```matlab
info = PsychOpenXR('GetInfo', hmd);
fprintf('Model: %s, EyeTracking=%d, HandTracking=%d\n', ...
        info.modelName, info.eyeTrackingSupported, info.articulatedHandTrackingSupported);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | OpenXR 장치 핸들 | 필수 |
| `info` *(반환)* | `handle`, `driver`, `type`(`'OpenXR'`), `modelName`, `separateEyePosesSupported`(`0`), `VRControllersSupported`, `handTrackingSupported`, `hapticFeedbackSupported`, `eyeTrackingSupported`, `articulatedHandTrackingSupported` 등 | — |

## 주의할 점

- `eyeTrackingSupported`는 `+1`(단일 시선 벡터 이상), `+2`(양안 눈별 데이터), `+1024`(HTC SRAnipal) 비트 조합이며, `articulatedHandTrackingSupported`는 `+1`이면 관절 손 추적을 지원합니다.
- `handTrackingSupported`나 `hapticFeedbackSupported`가 `1`이어도 실제 하드웨어 미연결 시 런타임에 동작하지 않을 수 있으며, 기본 햅틱(`HapticPulse`) 지원 여부는 `hapticFeedbackSupported == 1`로 확인합니다.
- 위 표준 필드 외의 확장 필드는 버전에 따라 변경될 수 있습니다(`help PsychVRHMD` 참고).

---
<sub>출처: [psychtoolbox.org/docs/PsychOpenXR](https://psychtoolbox.org/docs/PsychOpenXR) · 확인: 2026-12-24 · 관련: [PsychOpenXR](PsychVRToolbox/PsychOpenXR.md), [PsychOpenXR('AutoSetupHMD')](PsychOpenXR-AutoSetupHMD.md), [PsychOpenXR('PrepareRender')](PsychOpenXR-PrepareRender.md), [PsychVRHMD](PsychVRToolbox/PsychVRHMD.md)</sub>
