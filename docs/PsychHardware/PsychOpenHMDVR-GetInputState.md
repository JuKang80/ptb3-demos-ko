# PsychOpenHMDVR('GetInputState') — 컨트롤러 입력 상태 조회

지정한 컨트롤러 종류의 입력 상태를 반환합니다. 전용 컨트롤러 미지원 구성에서는 호환용으로 일반 키보드(`KbCheck`)를 통해 버튼 입력을 에뮬레이션합니다.

## 자주 쓰는 예시

```matlab
global OVR;
input = PsychOpenHMDVR('GetInputState', hmd, OVR.ControllerType_Active);
if input.Valid && input.Buttons(OVR.Button_A)
    disp('A 버튼 눌림');
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | OpenHMD 핸들 | 필수 |
| `controllerType` | 컨트롤러 상수 (`OVR.ControllerType_LTouch`, `_RTouch`, `_Touch`, `_Remote`, `_XBox`, `_Active`) | 필수 |
| `input` *(반환)* | `Valid`, `ActiveInputs`, `Time`, `Buttons` 등을 담은 입력 상태 구조체 | — |

## 주의할 점

- `PsychOpenHMDVR`의 키보드 호환 모드에서는 `input.Valid`, `input.Time`, `input.Buttons` 중심으로 버튼 입력만 제공되며 `OVR.Button_XXX` 상수로 키 상태를 확인합니다.
- 실제 물리 컨트롤러가 지원되는 경우 `ActiveInputs` 비트마스크(`+1`=Buttons, `+2`=Touches, `+4`=Trigger, `+8`=Grip, `+16`=Thumbstick)로 유효 범주를 구분할 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOpenHMDVR](https://psychtoolbox.org/docs/PsychOpenHMDVR) · 확인: 2026-12-24 · 관련: [PsychOpenHMDVR](PsychVRToolbox/PsychOpenHMDVR.md), [PsychOpenHMDVR('Controllers')](PsychOpenHMDVR-Controllers.md), [PsychOpenHMDVRCore('GetInputState')](PsychOpenHMDVRCore-GetInputState.md)</sub>
