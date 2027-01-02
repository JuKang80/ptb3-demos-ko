# PsychOpenXR('PrepareRender') — 입체 프레임 렌더링 시작 및 머리·손·시선 트래킹 조회

새 3D 입체 프레임 렌더링 사이클의 시작을 알리고, `reqmask`로 요청한 머리·컨트롤러·시선·관절 손 트래킹 정보와 VR 세션 상태를 구조체 `state`로 반환합니다.

## 자주 쓰는 예시

```matlab
state = PsychOpenXR('PrepareRender', hmd, userTransformMatrix, 1 + 2 + 4);
if bitand(state.SessionState, 16)
    break;   % 사용자가 종료(ShouldQuit) 요청
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | OpenXR 장치 핸들 | 필수 |
| `userTransformMatrix` | 트래킹된 머리 자세에 전역 적용할 `4x4` 오른손 좌표계(RHS) 변환 행렬 | 단위 행렬(변환 없음) |
| `reqmask` | 반환 정보 비트마스크 합 (`+1`=양안 카메라·모델뷰·머리 행렬, `+2`=양손 XR 컨트롤러 포즈, `+4`=시선 추적 2D·3D 데이터, `+8`=26관절 손·손가락 추적·핀치 제스처) | `1` |
| `targetTime` | 프레임 표시 예상 시각(머리·시선·손 자세 예측 기준) | 드라이버 기본 예측 시각 |
| `state` *(반환)* | `tracked`, `SessionState`, `modelView{1..2}`, `cameraView{1..2}`, `handStatus`, `gazeStatus`/`gazePos`/`gazeRayLocal`/`gazeRayGlobal`, `trackedJoints*`/`pinchStrengths` 등 | — |

## 주의할 점

- `state.tracked`는 방향(`+1`), 절대 위치(`+2`), 착용·표시 활성(`+128`)을 나타내며, `state.SessionState`는 제어권(`+1`), 활성(`+2`), 착용(`+4`), `DisplayLost`(`+8`, 세션 완전 재시작 필요), `ShouldQuit`(`+16`), `ShouldRecenter`(`+32`) 비트를 제공합니다.
- `+4`(시선 추적)의 결과 배열 길이는 구현에 따라 1(단안·합성), 2(좌·우안), 3(좌·우안+사이클롭스)으로 달라지며, `state.gazeStatus(i) == 3`(사용 가능+신뢰 임계 통과)인 샘플만 신뢰합니다. OpenXR 시선 타임스탬프(`gazeTime`)가 `targetTime`과 같으면 실측이 아닌 예측·보간 값일 수 있습니다.
- `+8`(관절 손 추적)은 양손(`hand=1,2`)의 26개 관절(`OVR.XR_HAND_JOINT_PALM`~`LITTLE_TIP`, 인덱스 `1`~`26`) 위치·쿼터니언·`4x4` 포즈 행렬과 조준(`aimPoseStatus`)·핀치 강도(`pinchStrengths`)를 반환하며, 불필요한 연산을 줄이려면 실제 필요한 비트만 `reqmask`에 포함합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOpenXR](https://psychtoolbox.org/docs/PsychOpenXR) · 확인: 2026-12-24 · 관련: [PsychOpenXR](PsychVRToolbox/PsychOpenXR.md), [PsychOpenXR('AutoSetupHMD')](PsychOpenXR-AutoSetupHMD.md), [PsychOpenXR('GetInfo')](PsychOpenXR-GetInfo.md), [PsychOpenXR('GetEyePose')](PsychOpenXR-GetEyePose.md)</sub>
