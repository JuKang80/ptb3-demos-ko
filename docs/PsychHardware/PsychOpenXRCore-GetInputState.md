# PsychOpenXRCore('GetInputState') — 입력 장치 상태 반환

OpenXR 장치에 연결된 컨트롤러의 버튼, 터치, 아날로그 트리거·그립, 엄지스틱 상태를 구조체로 반환합니다.

## 자주 쓰는 예시

```matlab
input = PsychOpenXRCore('GetInputState', openxrPtr, OVR.ControllerType_Active);
if input.Valid && bitand(input.ActiveInputs, 4)
    leftTrigger = input.Trigger(1);
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `openxrPtr` | OpenXR 장치 핸들 | 필수 |
| `controllerType` | 대상 컨트롤러(`OVR.ControllerType_LTouch`, `RTouch`, `Remote`, `XBox`, `Active` 중 하나) | 필수 |
| `input` *(반환)* | 컨트롤러 상태 구조체(`Valid`, `ActiveInputs`, `Time`, `Buttons`, `Touches`, `Trigger`, `Grip`, `Thumbstick`, `Thumbstick2`) | — |

## 주의할 점

- 입력 하드웨어가 비활성이거나 Psychtoolbox가 XR 입력 포커스를 잃으면 `input.Valid`가 `0`이 됩니다.
- `input.ActiveInputs` 비트마스크(`+1`=Buttons, `+2`=Touches, `+4`=Trigger, `+8`=Grip, `+16`=Thumbstick, `+32`=Thumbstick2)로 실제 물리 입력이 유효한 범주인지 먼저 확인합니다.
- `Trigger`·`Grip`은 왼손(1)·오른손(2) `0.0`~`1.0` 값이며, `Thumbstick`·`Thumbstick2`는 `2×2` 행렬(1열 왼손 `[x; y]`, 2열 오른손 `[x; y]`, `-1`~`+1`; 일부 컨트롤러는 트랙패드로 매핑)이고 `Buttons`·`Touches`는 `OVR.Button_*`·`OVR.Touch_*` 상수로 인덱싱합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOpenXRCore-GetInputState](https://psychtoolbox.org/docs/PsychOpenXRCore-GetInputState) · 확인: 2026-12-24 · 관련: [PsychOpenXRCore](PsychOpenXRCore.md), [PsychOpenXRCore('Controllers')](PsychOpenXRCore-Controllers.md), [PsychOpenXRCore('Start')](PsychOpenXRCore-Start.md), [PsychOpenXRCore('Stop')](PsychOpenXRCore-Stop.md), [PsychOpenXRCore('GetTrackingState')](PsychOpenXRCore-GetTrackingState.md)</sub>
