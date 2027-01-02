# PsychVRToolbox — 가상현실(VR/XR) 장치 드라이버 폴더 개요

> 📘 원문 번역본: [PsychVRToolbox — 원문 충실 번역](../../docs-full-ko/PsychHardware/PsychVRToolbox.md)

OpenXR, Oculus VR, OpenHMD 등 다양한 VR·XR 헤드마운트 디스플레이(HMD) 제어 드라이버와 타이밍·입력 테스트 스크립트를 모아 둔 폴더입니다.

## 자주 쓰는 예시

```matlab
% 폴더 내 VR 드라이버 및 테스트 목록 확인
help PsychVRToolbox;
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(폴더 개요)* | 범용 `PsychVRHMD`, 백엔드 `PsychOpenXR`·`PsychOculusVR1`·`PsychOculusVR`·`PsychOpenHMDVR`, 테스트 `CV1Test`·`VRInputStuffTest` 및 `OculusVR` 가이드 포함 | — |

## 주의할 점

- 새 실험 스크립트는 특정 제조사에 종속되지 않도록 범용 래퍼인 `PsychVRHMD`를 기준으로 작성하는 것이 권장됩니다.
- 고정밀 시각 제시 타이밍 검증은 `CV1Test`, 컨트롤러·시선·손 추적 점검은 `VRInputStuffTest`를 활용합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychVRToolbox](https://psychtoolbox.org/docs/PsychVRToolbox) · 확인: 2026-12-23 · 관련: [PsychVRHMD](PsychVRToolbox/PsychVRHMD.md), [PsychOpenXR](PsychVRToolbox/PsychOpenXR.md), [OculusVR](PsychVRToolbox/OculusVR.md), [CV1Test](PsychVRToolbox/CV1Test.md), [VRInputStuffTest](PsychVRToolbox/VRInputStuffTest.md)</sub>
