# PsychVRHMD('Stop') — HMD 실시간 동작 정지

VR HMD의 실시간 헤드 트래킹 동작을 일시 중지하고, 시행 사이 지시문·고정 십자 표시처럼 빡빡한 렌더링 루프가 돌지 않는 구간임을 드라이버에 알리는 명령입니다.

## 자주 쓰는 예시

```matlab
PsychVRHMD('Stop', hmd);
% 시행 간 지시문 또는 대기 처리 후 다시 시작
PsychVRHMD('Start', hmd);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | VR HMD 장치 핸들 | 필수 |

## 주의할 점

- `'Use2DViewsWhen3DStopped'` 키워드를 설정하면 정지 구간에 2D 쿼드 뷰를 표시하고, 생략하면 OpenXR 런타임에 따라 멀티스레딩으로 3D 표시를 안정화합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychVRHMD](https://psychtoolbox.org/docs/PsychVRHMD) · 확인: 2026-12-24 · 관련: [PsychVRHMD](PsychVRToolbox/PsychVRHMD.md), [PsychVRHMD('Start')](PsychVRHMD-Start.md), [PsychVRHMD('View2DParameters')](PsychVRHMD-View2DParameters.md)</sub>
