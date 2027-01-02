# PsychVRHMD('GetInputState') — VR 컨트롤러 입력 상태 조회

지정한 VR 컨트롤러의 버튼, 터치, 트리거, 그립, 썸스틱 상태를 담은 구조체 `input`을 반환하는 명령입니다.

## 자주 쓰는 예시

```matlab
global OVR;
inputState = PsychVRHMD('GetInputState', hmd, OVR.ControllerType_Active);
if inputState.Valid && inputState.Buttons(OVR.Button_A)
    disp('A 버튼이 눌렸습니다.');
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | VR HMD 장치 핸들 | 필수 |
| `controllerType` | 조회할 컨트롤러 상수(`OVR.ControllerType_Active`, `_Touch`, `_LTouch`, `_RTouch`, `_Remote`, `_XBox`) | 필수 |

## 주의할 점

- `input.ActiveInputs` 비트마스크(`+1`=Buttons, `+2`=Touches, `+4`=Trigger, `+8`=Grip, `+16`=Thumbstick, `+32`=Thumbstick2)로 실제 물리 입력이 지원되는 필드를 확인할 수 있습니다.
- 전용 VR 컨트롤러를 지원하지 않는 드라이버(`VRControllersSupported == 0`)에서는 `Valid`, `Time`, `Buttons`만 포함된 최소 에뮬레이션 구조체가 반환됩니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychVRHMD](https://psychtoolbox.org/docs/PsychVRHMD) · 확인: 2026-12-24 · 관련: [PsychVRHMD](PsychVRToolbox/PsychVRHMD.md), [PsychVRHMD('Controllers')](PsychVRHMD-Controllers.md), [PsychVRHMD('HapticPulse')](PsychVRHMD-HapticPulse.md)</sub>
