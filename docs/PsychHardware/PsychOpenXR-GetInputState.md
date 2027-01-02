# PsychOpenXR('GetInputState') — OpenXR 컨트롤러 입력 상태 조회

지정한 OpenXR 컨트롤러의 버튼·터치·트리거·그립·썸스틱(및 보조 2D 트랙패드/썸스틱) 입력 상태를 구조체로 반환합니다.

## 자주 쓰는 예시

```matlab
global OVR;
input = PsychOpenXR('GetInputState', hmd, OVR.ControllerType_Touch);
if input.Valid && bitand(input.ActiveInputs, 4) && input.Trigger(2) > 0.5
    disp('오른손 트리거 입력 감지');
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | OpenXR 장치 핸들 | 필수 |
| `controllerType` | `OVR.ControllerType_LTouch`, `_RTouch`, `_Touch`, `_Remote`, `_XBox`, `_Active` 중 하나 | 필수 |
| `input` *(반환)* | `Valid`, `Time`, `ActiveInputs`, `Buttons`, `Touches`, `Trigger*`, `Grip*`, `Thumbstick*`, `Thumbstick2` 구조체 | — |

## 주의할 점

- `input.ActiveInputs`는 실제 물리 입력이 유효한 범주의 비트 OR입니다(`+1`=Buttons, `+2`=Touches, `+4`=Trigger, `+8`=Grip, `+16`=Thumbstick, `+32`=Thumbstick2).
- `Buttons`·`Touches`는 `OVR.Button_XXX`·`OVR.Touch_XXX`로 인덱싱하며, `Trigger`·`Grip`(`0.0`~`1.0`, 좌=1·우=2)과 `Thumbstick`(`2x2`, 1열=좌·2열=우, `-1`~`+1`)은 필터·데드존 적용값과 `*NoDeadzone`, `*Raw` 원시값을 함께 제공합니다.
- 각 손에 두 번째 2D 입력(보조 썸스틱·트랙패드 등)이 있는 컨트롤러는 `Thumbstick2`로 값을 받습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOpenXR](https://psychtoolbox.org/docs/PsychOpenXR) · 확인: 2026-12-24 · 관련: [PsychOpenXR](PsychVRToolbox/PsychOpenXR.md), [PsychOpenXR('Controllers')](PsychOpenXR-Controllers.md), [PsychOpenXR('HapticPulse')](PsychOpenXR-HapticPulse.md)</sub>
