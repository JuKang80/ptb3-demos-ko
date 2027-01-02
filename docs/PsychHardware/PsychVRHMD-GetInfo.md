# PsychVRHMD('GetInfo') — HMD 장치 정보 및 지원 기능 구조체 반환

연결된 HMD의 드라이버 함수 핸들, 모델명, 컨트롤러·손·시선 트래킹 및 햅틱 피드백 지원 여부를 담은 표준 정보 구조체 `info`를 반환하는 명령입니다.

## 자주 쓰는 예시

```matlab
info = PsychVRHMD('GetInfo', hmd);
disp(info.modelName);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | 정보를 조회할 VR HMD 장치 핸들 | 필수 |

## 주의할 점

- 모든 장치에서 공통 제공하는 표준 필드에는 `handle`, `driver`, `type`, `subtype`, `modelName`, `separateEyePosesSupported`, `VRControllersSupported`, `handTrackingSupported`, `hapticFeedbackSupported`, `eyeTrackingSupported`, `articulatedHandTrackingSupported`가 있습니다.
- `handTrackingSupported`나 `hapticFeedbackSupported`가 `1`이어도 실제 컨트롤러가 꺼져 있거나 분리되어 있으면 런타임에 유효 데이터가 나오지 않을 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychVRHMD](https://psychtoolbox.org/docs/PsychVRHMD) · 확인: 2026-12-24 · 관련: [PsychVRHMD](PsychVRToolbox/PsychVRHMD.md), [PsychVRHMD('PrepareRender')](PsychVRHMD-PrepareRender.md), [PsychVRHMD('GetInputState')](PsychVRHMD-GetInputState.md)</sub>
