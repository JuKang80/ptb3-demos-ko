# PsychVRHMD('GetEyePose') — 한쪽 눈 스테레오 뷰 렌더링 정보 반환

헤드 트래킹 데이터를 기반으로 특정 렌더 패스(`0` 또는 `1`)에 해당하는 한쪽 눈의 `eyeIndex`, `modelView`, `cameraView` 행렬을 구조체로 반환하는 명령입니다.

## 자주 쓰는 예시

```matlab
for renderPass = 0:1
    eyePose = PsychVRHMD('GetEyePose', hmd, renderPass);
    Screen('SelectStereoDrawBuffer', window, eyePose.eyeIndex);
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | VR HMD 장치 핸들 | 필수 |
| `renderPass` | 렌더 패스 번호(`0`=첫 번째 패스, `1`=두 번째 패스) | 필수 |
| `userTransformMatrix` | 트래킹 머리 자세에 적용할 4×4 우측 좌표계(RHS) 전역 변환 행렬 | 단위 행렬 |
| `targetTime` | 프레임 표시 예상 시각(자세 예측 기준) | 드라이버 기본 예측 시각 |

## 주의할 점

- 최신 VR 런타임 대부분에서는 성능·품질 이점이 없으며(`info.separateEyePosesSupported == 0`), 이 경우 `PsychVRHMD('PrepareRender')`의 데이터를 그대로 쓰는 편이 더 효율적입니다.
- 첫 번째 렌더 패스(`0`)가 왼쪽 눈인지 오른쪽 눈인지는 HMD 스캔아웃 방향에 따라 드라이버가 결정하므로 `eyePose.eyeIndex`를 그대로 `SelectStereoDrawBuffer`에 전달합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychVRHMD](https://psychtoolbox.org/docs/PsychVRHMD) · 확인: 2026-12-24 · 관련: [PsychVRHMD](PsychVRToolbox/PsychVRHMD.md), [PsychVRHMD('PrepareRender')](PsychVRHMD-PrepareRender.md), [PsychVRHMD('GetInfo')](PsychVRHMD-GetInfo.md)</sub>
