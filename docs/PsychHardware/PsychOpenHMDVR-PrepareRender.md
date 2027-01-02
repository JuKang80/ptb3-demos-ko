# PsychOpenHMDVR('PrepareRender') — 입체 프레임 렌더링 시작 및 트래킹 상태 조회

새 3D 입체 프레임 렌더링 사이클의 시작을 알리고, 헤드 트래킹 기반 양안 카메라·모델뷰 행렬과 세션 상태를 담은 구조체 `state`를 반환합니다.

## 자주 쓰는 예시

```matlab
state = PsychOpenHMDVR('PrepareRender', hmd, userTransformMatrix, 1);
for eye = 0:1
    Screen('SelectStereoDrawBuffer', window, eye);
    % state.modelView{eye + 1}로 해당 눈 장면 렌더링
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | OpenHMD 핸들 | 필수 |
| `userTransformMatrix` | 트래킹된 머리 자세에 전역 적용할 `4x4` 오른손 좌표계(RHS) 변환 행렬 | 단위 행렬(변환 없음) |
| `reqmask` | 반환 정보 비트마스크 (`+1`=양안 카메라·모델뷰·머리 행렬, `+2`=양손 트래킹 행렬) | `1` |
| `targetTime` | 프레임 표시 예상 시각(자세 예측 기준) | 드라이버 기본 예측 시각 |
| `state` *(반환)* | `tracked`, `SessionState`, `modelView{1..2}`, `cameraView{1..2}`, `localHeadPoseMatrix`, `globalHeadPoseMatrix` 등 | — |

## 주의할 점

- `state.tracked`는 방향(`+1`), 절대 위치(`+2`), 표시 활성 호환 플래그(`+128`)를 반환하며, `state.SessionState`는 OpenHMD에서 종료·재중심화·착용 감지를 지원하지 않아 항상 `+7`을 반환합니다.
- OpenHMD 드라이버는 핸드 트래킹을 지원하지 않아 `reqmask`에 `+2`를 포함해도 `state.handStatus`는 `[0, 0]`, 손 자세 행렬은 단위 행렬로 반환됩니다.
- 불필요한 연산을 줄이려면 실제로 필요한 비트만 `reqmask`에 요청합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOpenHMDVR](https://psychtoolbox.org/docs/PsychOpenHMDVR) · 확인: 2026-12-24 · 관련: [PsychOpenHMDVR](PsychVRToolbox/PsychOpenHMDVR.md), [PsychOpenHMDVR('GetEyePose')](PsychOpenHMDVR-GetEyePose.md), [PsychOpenHMDVR('GetInfo')](PsychOpenHMDVR-GetInfo.md)</sub>
