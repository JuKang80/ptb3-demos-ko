# PsychVRHMD('Start') — HMD 실시간 트래킹·렌더링 시작

VR HMD의 실시간 헤드 트래킹 및 3D 렌더링 루프 동작을 시작(또는 `Stop` 이후 재개)하는 명령입니다.

## 자주 쓰는 예시

```matlab
PsychVRHMD('Start', hmd);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | VR HMD 장치 핸들 | 필수 |

## 주의할 점

- `'Use2DViewsWhen3DStopped'` 옵션을 사용했다면 `'Stop'` 구간에서 쓰던 2D 뷰에서 정규 3D 투영 뷰로 되돌리며, OpenXR 런타임에서는 멀티스레드 안정화 상태에서 일반 동작으로 복귀합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychVRHMD](https://psychtoolbox.org/docs/PsychVRHMD) · 확인: 2026-12-24 · 관련: [PsychVRHMD](PsychVRToolbox/PsychVRHMD.md), [PsychVRHMD('Stop')](PsychVRHMD-Stop.md), [PsychVRHMD('PrepareRender')](PsychVRHMD-PrepareRender.md)</sub>
