# PsychOculusVR1('GetInfo') — Oculus SDK 1.x HMD 정보 구조체 조회

열려 있는 Oculus HMD의 핸들, 드라이버, 모델명 및 눈별 자세 지원 여부 등 장치 메타데이터 구조체를 반환합니다.

## 자주 쓰는 예시

```matlab
info = PsychOculusVR1('GetInfo', hmd);
fprintf('Model: %s (separateEyePoses=%d)\n', info.modelName, info.separateEyePosesSupported);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | Oculus HMD 핸들 | 필수 |
| `info` *(반환)* | `handle`, `driver`, `type`, `modelName`, `separateEyePosesSupported` 등을 담은 정보 구조체 | — |

## 주의할 점

- 장기 호환이 보장되는 표준 필드는 `handle`, `driver`(`@PsychOculusVR1`), `type`(`'Oculus'`), `modelName`, `separateEyePosesSupported`입니다.
- 그 외 확장 필드는 드라이버 버전에 따라 변경될 수 있으며, 공통 필드 정의는 `help PsychVRHMD`를 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOculusVR1](https://psychtoolbox.org/docs/PsychOculusVR1) · 확인: 2026-12-24 · 관련: [PsychOculusVR1](PsychVRToolbox/PsychOculusVR1.md), [PsychOculusVR1('GetEyePose')](PsychOculusVR1-GetEyePose.md), [PsychVRHMD](PsychVRToolbox/PsychVRHMD.md)</sub>
