# PsychOculusVR1('SetBasicQuality') — 렌더링 품질·성능 균형 수준 설정

지정한 Oculus HMD의 렌더링 품질과 필요한 GPU 연산 부하 사이의 기본 균형 수준(`basicQuality`)을 설정합니다.

## 자주 쓰는 예시

```matlab
PsychOculusVR1('SetBasicQuality', hmd, 1);   % 최고 품질·최대 연산량 설정
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | Oculus HMD 핸들 | 필수 |
| `basicQuality` | 품질·성능 절충 수준 (`0`=최저 품질·최소 GPU 부하 ~ `1`=최고 품질·최대 부하) | 필수 |

## 주의할 점

- `AutoSetupHMD`나 `SetupRenderingParameters`에서 지정한 초기 품질 설정을 실행 중 조정할 때 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOculusVR1](https://psychtoolbox.org/docs/PsychOculusVR1) · 확인: 2026-12-24 · 관련: [PsychOculusVR1](PsychVRToolbox/PsychOculusVR1.md), [PsychOculusVR1('AutoSetupHMD')](PsychOculusVR1-AutoSetupHMD.md), [PsychOculusVR1('SetupRenderingParameters')](PsychOculusVR1-SetupRenderingParameters.md)</sub>
