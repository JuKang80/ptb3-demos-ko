# PsychVRHMD('View2DParameters') — 2D 쿼드 뷰 위치·크기·방향 조회·설정

`'Monoscopic'`, `'Stereoscopic'` 모드 또는 3D 정지 구간의 2D 쿼드 뷰에 대해 눈별 가상 스크린의 3D 위치(m), 크기(m), 방향(쿼터니언 또는 z축 회전각)을 조회·설정하는 명령입니다.

## 자주 쓰는 예시

```matlab
[oldPos, oldSize, oldOri] = PsychVRHMD('View2DParameters', hmd, 0, [0 0 -0.5], [0.8 1.0], 0);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | VR HMD 장치 핸들 | 필수 |
| `eye` | 대상 눈(`0`=왼쪽 눈 또는 단안 뷰, `1`=스테레오 오른쪽 눈) | 필수 |
| `position` | 눈 기준 가상 스크린 중심 3D 좌표 `[x, y, z]`(미터) | 변경 안 함 |
| `size` | 가상 스크린 크기 `[width, height]`(미터; 기본 높이 1 m, 종횡비 유지) | 변경 안 함 |
| `orientation` | 4원소 쿼터니언 `[rx, ry, rz, rw]` 또는 z축 회전 각도(도) | 변경 안 함 |

## 주의할 점

- 초기 기본 위치는 정면 주시 방향의 편안한 시청 거리이며, 기본 크기는 높이 1 m를 기준으로 온스크린 창 종횡비를 유지해 도형 왜곡을 방지합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychVRHMD](https://psychtoolbox.org/docs/PsychVRHMD) · 확인: 2026-12-24 · 관련: [PsychVRHMD](PsychVRToolbox/PsychVRHMD.md), [PsychVRHMD('Stop')](PsychVRHMD-Stop.md), [PsychVRHMD('SetupRenderingParameters')](PsychVRHMD-SetupRenderingParameters.md)</sub>
