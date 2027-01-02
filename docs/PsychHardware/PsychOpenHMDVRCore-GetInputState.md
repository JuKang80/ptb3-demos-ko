# PsychOpenHMDVRCore('GetInputState') — 컨트롤러 입력 상태 조회

OpenHMD 장치에 연결된 지정 컨트롤러의 버튼·터치·트리거·그립·썸스틱 입력 상태를 구조체로 반환합니다.

## 자주 쓰는 예시

```matlab
global OVR;
input = PsychOpenHMDVRCore('GetInputState', openhmdPtr, OVR.ControllerType_Active);
if input.Valid && input.Trigger(2) > 0.5
    disp('오른손 트리거 입력 감지');
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `openhmdPtr` | OpenHMD 장치 핸들 | 필수 |
| `controllerType` | `OVR.ControllerType_LTouch`, `_RTouch`, `_Remote`, `_Active` 등 컨트롤러 비트마스크 (`_XBox`는 미지원) | 필수 |
| `input` *(반환)* | `Valid`, `ActiveInputs`, `Time`, `Buttons`, `Touches`, `Trigger*`, `Grip*`, `Thumbstick*` 구조체 | — |

## 주의할 점

- `input.ActiveInputs`는 실제 물리 입력이 유효한 범주를 비트 OR로 반환합니다(`+1`=Buttons, `+2`=Touches, `+4`=Trigger, `+8`=Grip, `+16`=Thumbstick).
- `Buttons`·`Touches`는 각각 `OVR.Button_XXX`·`OVR.Touch_XXX` 상수로 인덱싱하며, `Trigger`·`Grip`(`0.0`~`1.0`, 좌=1·우=2)과 `Thumbstick`(`2x2` 행렬, 1열=좌·2열=우, `-1`~`+1`)은 필터·데드존 적용값과 `*NoDeadzone`, `*Raw` 원시값을 함께 제공합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOpenHMDVRCore-GetInputState](https://psychtoolbox.org/docs/PsychOpenHMDVRCore-GetInputState) · 확인: 2026-12-24 · 관련: [PsychOpenHMDVRCore](PsychOpenHMDVRCore.md), [PsychOpenHMDVRCore('GetTrackingState')](PsychOpenHMDVRCore-GetTrackingState.md), [PsychOpenHMDVRCore('HapticPulse')](PsychOpenHMDVRCore-HapticPulse.md)</sub>
