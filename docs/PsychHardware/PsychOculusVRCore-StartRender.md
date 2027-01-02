# PsychOculusVRCore('StartRender') — 입체 렌더 사이클 시작 및 양안 포즈 조회

지정한 Oculus 장치에서 새 헤드 트래킹 3D 렌더 사이클의 시작을 알리고, 양안 카메라 포즈·추적 상태·프레임 예측 타이밍을 반환합니다.

## 자주 쓰는 예시

```matlab
[eyePoseL, eyePoseR, tracked, frameTiming] = PsychOculusVRCore('StartRender', oculusPtr);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `oculusPtr` | Oculus 장치 핸들 | 필수 |
| `eyePoseL`, `eyePoseR` *(반환)* | 좌·우안 위치+회전 쿼터니언 7요소 벡터 `[tx, ty, tz, rx, ry, rz, rw]` | — |
| `tracked` *(반환)* | 추적 상태 비트마스크 (`0`=미추적, `+1`=방향, `+2`=위치, `+4`=카메라 포즈; 모두 추적 시 `7`) | — |
| `frameTiming` *(반환)* | 7요소 예측 타이밍 벡터 `[Delta, ThisFrame, TimewarpPoint, NextFrame, ScanoutMidpoint, EyeScanout0, EyeScanout1]`(초) | — |

## 주의할 점

- 렌더 패스별 스캔아웃 최적화가 필요하면 `GetEyePose`를 추가로 호출하고, 프레임 종료는 일반적으로 `Screen('Flip')`이 `EndFrameTiming`을 자동 호출해 처리합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOculusVRCore-StartRender](https://psychtoolbox.org/docs/PsychOculusVRCore-StartRender) · 확인: 2026-12-24 · 관련: [PsychOculusVRCore](PsychOculusVRCore.md), [PsychOculusVRCore('GetEyePose')](PsychOculusVRCore-GetEyePose.md), [PsychOculusVRCore('EndFrameTiming')](PsychOculusVRCore-EndFrameTiming.md)</sub>
