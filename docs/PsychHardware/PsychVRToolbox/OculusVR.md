# OculusVR — Oculus VR 제품 드라이버 설정 가이드

Oculus Rift(DK1, DK2, CV1 이후) 및 Oculus Touch 컨트롤러를 Psychtoolbox에서 사용하기 위한 운영체제별 런타임·디스플레이 설정과 권장 드라이버를 안내하는 문서입니다.

## 자주 쓰는 예시

```matlab
% Oculus HMD 기본 단안/입체 데모 실행
VRHMDDemo(0);  % 단안 표시 데모
VRHMDDemo(1);  % 입체 표시 데모
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(설정 안내 문서)* | `help OculusVR`로 확인하는 Oculus VR 하드웨어 설정 가이드 | — |

## 주의할 점

- Windows의 Rift CV1 이후 모델과 Touch 컨트롤러는 Oculus 런타임 v1.16+ 기반 `PsychOculusVR1`을, 구형 DK1·DK2는 0.5.0.1 런타임 기반 `PsychOculusVR`을, Linux의 CV1은 실험적 `PsychOpenHMDVR`을 사용합니다.
- 다른 벤더 헤드셋까지 이식 가능한 실험 코드를 작성하려면 Oculus 전용 기능이 꼭 필요한 경우를 제외하고 범용 드라이버인 `PsychVRHMD`를 사용하는 것이 권장됩니다.
- Linux/X11에서 최상의 성능과 타이밍을 얻으려면 Rift 디스플레이용 별도 X-Screen 설정(`LinuxX11ExampleXorgConfs` 참고)을 사용하고, 실험 전 `PsychDocumentation/Oculus_Health_and_Safety_Warnings.pdf`를 숙지합니다.

---
<sub>출처: [psychtoolbox.org/docs/OculusVR](https://psychtoolbox.org/docs/OculusVR) · 확인: 2026-12-23 · 관련: [PsychVRToolbox](../PsychVRToolbox.md), [PsychVRHMD](PsychVRHMD.md), [PsychOculusVR](PsychOculusVR.md), [PsychOculusVR1](PsychOculusVR1.md), [PsychOpenHMDVR](PsychOpenHMDVR.md)</sub>
