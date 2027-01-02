# PsychVRHMD('SetBasicQuality') — HMD 기본 렌더링 품질 수준 설정

VR HMD 렌더링의 시각 품질과 GPU 성능 부하 사이의 기본 균형 수준(`basicQuality`)을 설정하는 명령입니다.

## 자주 쓰는 예시

```matlab
PsychVRHMD('SetBasicQuality', hmd, 1);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | VR HMD 장치 핸들 | 필수 |
| `basicQuality` | 품질과 GPU 성능 균형을 결정하는 기본 품질 수준 값 | 필수 |

## 주의할 점

- 지원하는 품질 단계와 실제 렌더링 효과는 사용하는 하위 VR 드라이버(`PsychOculusVR1`, `PsychOpenXR` 등)에 따라 다릅니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychVRHMD](https://psychtoolbox.org/docs/PsychVRHMD) · 확인: 2026-12-24 · 관련: [PsychVRHMD](PsychVRToolbox/PsychVRHMD.md), [PsychVRHMD('SetupRenderingParameters')](PsychVRHMD-SetupRenderingParameters.md)</sub>
