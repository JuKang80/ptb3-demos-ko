# PsychOculusVR1('RecenterTrackingOrigin') — 트래킹 원점 재중심화

현재 HMD의 위치와 방향을 기준으로 트래킹 좌표계의 원점을 다시 맞추고 성공 여부를 반환합니다.

## 자주 쓰는 예시

```matlab
success = PsychOculusVR1('RecenterTrackingOrigin', hmd);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | Oculus HMD 핸들 | 필수 |
| `success` *(반환)* | 재중심화 성공 시 `1`, 실패 시 `0` | — |

## 주의할 점

- HMD가 대략 수평을 유지하지 않고 위쪽이나 아래쪽을 크게 향한 상태에서는 재중심화가 거부되어 `0`을 반환할 수 있습니다.
- Oculus GUI나 사용자 입력으로 재중심화가 요청된 경우에는 `PrepareRender` 호출 중 자동으로 실행됩니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOculusVR1](https://psychtoolbox.org/docs/PsychOculusVR1) · 확인: 2026-12-24 · 관련: [PsychOculusVR1](PsychVRToolbox/PsychOculusVR1.md), [PsychOculusVR1('TrackingOriginType')](PsychOculusVR1-TrackingOriginType.md), [PsychOculusVR1('PrepareRender')](PsychOculusVR1-PrepareRender.md)</sub>
