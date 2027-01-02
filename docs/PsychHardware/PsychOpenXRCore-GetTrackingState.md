# PsychOpenXRCore('GetTrackingState') — 위치·방향 추적 상태 반환

지정한 목표 시점에 예측된 OpenXR HMD의 머리·눈, 터치 컨트롤러, 시선, 관절 손 추적 상태를 반환합니다.

## 자주 쓰는 예시

```matlab
[state, touch, gaze, hands] = PsychOpenXRCore('GetTrackingState', openxrPtr);
state = PsychOpenXRCore('GetTrackingState', openxrPtr, 0, 1);   % 머리·눈 추적만 조회
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `openxrPtr` | OpenXR 장치 핸들 | 필수 |
| `predictionTime` | 위치·방향을 예측할 목표 시점(초; `0`이면 다음 가능한 프레임 중간 시점) | 다음 프레임 중간 시점 |
| `reqMask` | 요청할 추적 데이터 비트마스크(`+1`=머리·눈, `+2`=손 컨트롤러, `+4`=눈 응시, `+8`=관절 손·손가락) | 모든 정보 반환 |
| `state` *(반환)* | 머리·세션 구조체(`Time`, `Status`, `SessionState`, `CalibratedOrigin`, `EyePoseLeft`, `EyePoseRight`) | — |
| `touch` *(반환)* | 왼손(`1`)·오른손(`2`) 터치 컨트롤러 구조체 배열(`Time`, `Status`, `HandPose`, `HandLinearSpeed`, `HandAngularSpeed`) | — |
| `gaze` *(반환)* | 눈 응시 추적 구조체 배열(`Time`, `Status`, `GazePose`; 양안은 `1`=왼눈·`2`=오른눈, 단안은 1개) | — |
| `hands` *(반환)* | 왼손(`1`)·오른손(`2`) 관절 손 추적 구조체 배열(`Tracked`, `Joints` `9×26`, `JointPosesMatrix` `4×4×26`, 선택 `AimPoseStatus`·`AimPoseMatrix`·`PinchStrengths`) | — |

## 주의할 점

- `state.SessionState`에 `+8`(DisplayLost)이 켜지면 하드웨어·소프트웨어 오작동이므로 세션을 완전히 종료해 복구해야 하고, `+16`(ShouldQuit)이 켜지면 사용자 인터페이스의 종료 요청에 따라 세션을 정리합니다.
- `gaze.Status`가 `+1`이면 실측이 아닌 추정 정보이므로 신뢰하면 안 되며, 실제 추적된 응시 데이터는 `+2` 플래그로 확인합니다(시간 산출 불가 시 `gaze.Time`은 `NaN`).
- 자세 벡터는 `[x, y, z, rx, ry, rz, rw]`(3D 위치 + 쿼터니언) 형식이며, `hands.Joints`의 26개 열 순서는 OpenXR `XR_EXT_hand_tracking` 사양을 따릅니다(1행 상태: `0`=없음, `1`=보간·외삽, `3`=완전 추적).

---
<sub>출처: [psychtoolbox.org/docs/PsychOpenXRCore-GetTrackingState](https://psychtoolbox.org/docs/PsychOpenXRCore-GetTrackingState) · 확인: 2026-12-24 · 관련: [PsychOpenXRCore](PsychOpenXRCore.md), [PsychOpenXRCore('Start')](PsychOpenXRCore-Start.md), [PsychOpenXRCore('Stop')](PsychOpenXRCore-Stop.md), [PsychOpenXRCore('GetInputState')](PsychOpenXRCore-GetInputState.md), [PsychOpenXRCore('ReferenceSpaceType')](PsychOpenXRCore-ReferenceSpaceType.md)</sub>
