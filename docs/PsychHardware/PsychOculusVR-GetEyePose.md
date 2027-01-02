# PsychOculusVR('GetEyePose') — 한쪽 눈 렌더링 자세 조회

헤드 트래킹 데이터를 바탕으로 지정한 렌더 패스(한쪽 눈)의 입체 뷰 렌더링에 필요한 카메라·모델뷰 행렬과 눈 인덱스를 반환합니다.

## 자주 쓰는 예시

```matlab
for renderPass = 0:1
    eyePose = PsychOculusVR('GetEyePose', hmd, renderPass, userTransformMatrix);
    Screen('SelectStereoDrawBuffer', window, eyePose.eyeIndex);
    % eyePose.modelView 또는 eyePose.cameraView로 장면 렌더링
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | Oculus HMD 핸들 | 필수 |
| `renderPass` | 렌더 패스 번호 (`0`=첫 번째 패스, `1`=두 번째 패스) | 필수 |
| `userTransformMatrix` | 트래킹된 머리 자세에 전역 적용할 `4x4` 오른손 좌표계(RHS) 변환 행렬 | 단위 행렬(변환 없음) |
| `targetTime` | 프레임 표시 예상 시각(자세 예측 기준) | 드라이버 기본 예측 시각 |
| `eyePose` *(반환)* | `eyeIndex`, `modelView`, `cameraView`, `localHeadPoseMatrix`, `globalHeadPoseMatrix` 구조체 | — |

## 주의할 점

- 첫 번째 패스(`0`)가 왼쪽 눈인지 오른쪽 눈인지는 HMD 스캔아웃 방향에 따라 지각 지연을 최소화하도록 드라이버가 자동 결정하므로, 반드시 `eyePose.eyeIndex`(`0`=왼쪽, `1`=오른쪽)를 `Screen('SelectStereoDrawBuffer')`에 넘깁니다.
- `eyePose.modelView`는 OpenGL `GL_MODELVIEW`에 바로 쓰고, 그 역행렬인 `eyePose.cameraView`는 월드 기준 카메라 행렬이 필요한 3D 엔진(예: Horde3D)에 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOculusVR](https://psychtoolbox.org/docs/PsychOculusVR) · 확인: 2026-12-24 · 관련: [PsychOculusVR](PsychVRToolbox/PsychOculusVR.md), [PsychOculusVR('PrepareRender')](PsychOculusVR-PrepareRender.md), [PsychOculusVR('GetEyeShiftVector')](PsychOculusVR-GetEyeShiftVector.md), [PsychOculusVR('GetInfo')](PsychOculusVR-GetInfo.md)</sub>
