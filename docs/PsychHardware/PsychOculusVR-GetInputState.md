# PsychOculusVR('GetInputState') — 컨트롤러 입력 상태 조회

지정한 컨트롤러 종류의 입력 상태를 반환합니다. 클래식 Oculus 드라이버에서는 호환용으로 일반 키보드(`KbCheck`)를 통해 버튼 입력만 에뮬레이션합니다.

## 자주 쓰는 예시

```matlab
global OVR;
input = PsychOculusVR('GetInputState', hmd, OVR.ControllerType_Active);
if input.Valid && input.Buttons(OVR.Button_A)
    disp('A 버튼 눌림');
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | Oculus HMD 핸들 | 필수 |
| `controllerType` | 컨트롤러 상수 (`OVR.ControllerType_LTouch`, `_RTouch`, `_Touch`, `_Remote`, `_XBox`, `_Active`) | 필수 |
| `input` *(반환)* | `Valid`, `ActiveInputs`, `Time`, `Buttons` 필드를 담은 입력 상태 구조체 | — |

## 주의할 점

- 클래식 `PsychOculusVR` 드라이버는 전용 VR 컨트롤러를 지원하지 않아 `KbCheck` 기반 키보드 매핑으로 버튼만 에뮬레이션하므로 `input.Valid`와 `input.ActiveInputs`가 항상 `1`입니다.
- `input.Buttons`는 `KbCheck`의 `keyCode`와 유사한 버튼 상태 벡터이며 `OVR.Button_XXX` 상수로 각 버튼을 인덱싱합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOculusVR](https://psychtoolbox.org/docs/PsychOculusVR) · 확인: 2026-12-24 · 관련: [PsychOculusVR](PsychVRToolbox/PsychOculusVR.md), [PsychOculusVR('Controllers')](PsychOculusVR-Controllers.md), [PsychOculusVR('HapticPulse')](PsychOculusVR-HapticPulse.md)</sub>
