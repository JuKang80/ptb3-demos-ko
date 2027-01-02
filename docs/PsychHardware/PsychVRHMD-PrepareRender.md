# PsychVRHMD('PrepareRender') — 새 스테레오 프레임 렌더링 시작과 트래킹 상태 조회

매 스테레오 프레임 렌더링 시작 시점에 호출해 헤드·손 컨트롤러·시선·관절형 손 트래킹 자세 행렬과 세션 상태(`state`)를 반환하는 핵심 명령입니다.

## 자주 쓰는 예시

```matlab
state = PsychVRHMD('PrepareRender', hmd, userTransformMatrix, 1);
for eye = 0:1
    Screen('SelectStereoDrawBuffer', window, eye);
    modelView = state.modelView{eye + 1};
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | VR HMD 장치 핸들 | 필수 |
| `userTransformMatrix` | 트래킹 머리 자세에 전역으로 적용할 4×4 우측 좌표계(RHS) 변환 행렬 | 단위 행렬 |
| `reqmask` | 요청 정보 비트마스크 합(`+1`=눈 카메라 행렬, `+2`=손 컨트롤러, `+4`=시선 트래킹, `+8`=관절형 손 트래킹) | `1` |
| `targetTime` | 프레임 표시 예상 시각(자세·시선 예측 기준) | 드라이버 기본 예측 시각 |

## 주의할 점

- 계산 비용이 큰 트래킹 항목이 있으므로 실제로 필요한 플래그만 `reqmask`에 합산해 요청합니다.
- `state.tracked`(+1=방향, +2=절대 위치, +128=착용·표시 중)와 `state.SessionState`(+1=제어권 있음, +8=DisplayLost, +16=ShouldQuit, +32=ShouldRecenter)는 항상 반환됩니다.
- 시선 트래킹(`+4`)은 `state.gazeStatus(i) == 3`(유효+신뢰 가능)을 확인해 사용하며, 관절형 손 트래킹(`+8`)은 양손 각 26개 관절(`OVR.XR_HAND_JOINT_*`)과 핀치·조준 자세를 제공합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychVRHMD](https://psychtoolbox.org/docs/PsychVRHMD) · 확인: 2026-12-24 · 관련: [PsychVRHMD](PsychVRToolbox/PsychVRHMD.md), [PsychVRHMD('GetEyePose')](PsychVRHMD-GetEyePose.md), [PsychVRHMD('GetStaticRenderParameters')](PsychVRHMD-GetStaticRenderParameters.md), [PsychVRHMD('Start')](PsychVRHMD-Start.md)</sub>
