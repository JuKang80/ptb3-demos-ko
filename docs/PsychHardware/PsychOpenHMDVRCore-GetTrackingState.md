# PsychOpenHMDVRCore('GetTrackingState') — 머리·양손 추적 상태 조회

OpenHMD 장치의 머리 포즈·속도·가속도 구조체(`state`)와 좌·우 터치 컨트롤러 추적 구조체 배열(`touch`)을 반환합니다.

## 자주 쓰는 예시

```matlab
[state, touch] = PsychOpenHMDVRCore('GetTrackingState', openhmdPtr, 0);
headPose = state.HeadPose;        % [x, y, z, rx, ry, rz, rw]
leftHandPose = touch(1).HandPose; % 왼손 컨트롤러 포즈
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `openhmdPtr` | OpenHMD 장치 핸들 | 필수 |
| `predictionTime` | 예측 목표 시각(초 단위; 현재 미구현으로 조용히 무시됨) | `0` |
| `state` *(반환)* | 머리 `Time`, `Status`, `HeadPose`, `HeadLinearSpeed`, `HeadAngularSpeed`, `HeadLinearAcceleration`, `HeadAngularAcceleration` 구조체 | — |
| `touch` *(반환)* | 2요소 구조체 배열(`touch(1)`=왼손, `touch(2)`=오른손; `Time`, `Status`, `HandPose`, 속도·가속도 포함) | — |

## 주의할 점

- `state.Status`는 비트마스크(`+1`=방향, `+2`=위치, `+4`=카메라 포즈, `+32`=위치 하드웨어 연결, `+128`=디스플레이 연결)이며, `touch(i).Status`는 `0`(미연결), `+1`(방향), `+2`(위치)입니다.
- HMD 모델과 `libopenhmd` 버전에 따라 일부 속도·가속도 필드는 갱신되지 않을 수 있으며, `predictionTime`은 현재 무시됩니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOpenHMDVRCore-GetTrackingState](https://psychtoolbox.org/docs/PsychOpenHMDVRCore-GetTrackingState) · 확인: 2026-12-24 · 관련: [PsychOpenHMDVRCore](PsychOpenHMDVRCore.md), [PsychOpenHMDVRCore('Start')](PsychOpenHMDVRCore-Start.md), [PsychOpenHMDVRCore('Stop')](PsychOpenHMDVRCore-Stop.md), [PsychOpenHMDVRCore('GetInputState')](PsychOpenHMDVRCore-GetInputState.md)</sub>
