# PsychOculusVR1('PrepareRender') — 입체 프레임 렌더링 시작 및 트래킹 상태 조회

새 3D 입체 프레임 렌더링 사이클의 시작을 알리고, 헤드·컨트롤러 트래킹 행렬과 VR 세션 상태를 담은 구조체 `state`를 반환합니다.

## 자주 쓰는 예시

```matlab
state = PsychOculusVR1('PrepareRender', hmd, userTransformMatrix, 1 + 2);
if bitand(state.SessionState, 16)
    break;   % 사용자가 종료(ShouldQuit) 요청
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | Oculus HMD 핸들 | 필수 |
| `userTransformMatrix` | 트래킹된 머리 자세에 전역 적용할 `4x4` 오른손 좌표계(RHS) 변환 행렬 | 단위 행렬(변환 없음) |
| `reqmask` | 반환 정보 비트마스크 (`+1`=양안 카메라·모델뷰·머리 행렬, `+2`=양손 Touch 컨트롤러 자세 행렬) | `1` |
| `targetTime` | 프레임 표시 예상 시각(자세 예측 기준) | 드라이버 기본 예측 시각 |
| `state` *(반환)* | `tracked`, `SessionState`, `modelView{1..2}`, `cameraView{1..2}`, `handStatus`, `*HandPoseMatrix` 등 | — |

## 주의할 점

- `state.tracked`는 방향(`+1`), 절대 위치(`+2`), 착용·표시 활성(`+128`)을 나타내며, `state.SessionState`는 제어권(`+1`), HMD 활성(`+2`), 착용(`+4`), `DisplayLost`(`+8`, 세션 완전 재시작 필요), `ShouldQuit`(`+16`), `ShouldRecenter`(`+32`) 비트를 제공합니다.
- `reqmask`에 `+2`를 포함하면 `state.handStatus(1..2)`(`0`=미추적, `1`=방향, `2`=위치, `3`=방향+위치)와 함께 `localHandPoseMatrix`, `globalHandPoseMatrix`, `globalHandPoseInverseMatrix`를 반환합니다.
- 불필요한 연산을 줄이려면 실제로 필요한 정보 비트만 `reqmask`에 요청합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOculusVR1](https://psychtoolbox.org/docs/PsychOculusVR1) · 확인: 2026-12-24 · 관련: [PsychOculusVR1](PsychVRToolbox/PsychOculusVR1.md), [PsychOculusVR1('GetEyePose')](PsychOculusVR1-GetEyePose.md), [PsychOculusVR1('RecenterTrackingOrigin')](PsychOculusVR1-RecenterTrackingOrigin.md)</sub>
