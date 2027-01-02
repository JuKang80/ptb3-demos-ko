# PsychOculusVR('GetInfo') — Oculus HMD 장치 정보 구조체 조회

열려 있는 Oculus HMD의 핸들, 드라이버, 모델명 및 눈별 자세 지원 여부 등 장치 메타데이터 구조체를 반환합니다.

## 자주 쓰는 예시

```matlab
info = PsychOculusVR('GetInfo', hmd);
fprintf('Model: %s (separateEyePoses=%d)\n', info.modelName, info.separateEyePosesSupported);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | Oculus HMD 핸들 | 필수 |
| `info` *(반환)* | `handle`, `driver`, `type`, `modelName`, `separateEyePosesSupported` 등을 담은 정보 구조체 | — |

## 주의할 점

- 장기 호환이 보장되는 핵심 필드는 `handle`, `driver`(예: `@PsychOculusVR`), `type`(예: `'Oculus'`), `modelName`(예: `'Rift DK2'`), `separateEyePosesSupported`입니다.
- Rift DK1·DK2에서는 빠른 머리 움직임의 품질 개선을 위해 `separateEyePosesSupported`가 항상 `1`이므로 `GetEyePose` 사용이 권장됩니다.
- 그 외 확장 필드는 버전에 따라 변경될 수 있으며, 공통 필드 목록은 `help PsychVRHMD`를 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOculusVR](https://psychtoolbox.org/docs/PsychOculusVR) · 확인: 2026-12-24 · 관련: [PsychOculusVR](PsychVRToolbox/PsychOculusVR.md), [PsychOculusVR('GetEyePose')](PsychOculusVR-GetEyePose.md), [PsychVRHMD](PsychVRToolbox/PsychVRHMD.md)</sub>
