# PsychOculusVRCore('Start') — 머리 방향·위치 추적 시작

> 📘 원문 번역본: [PsychOculusVRCore('Start') — 원문 충실 번역](../../docs-full-ko/PsychHardware/PsychOculusVRCore-Start.md)

지정한 Oculus 장치에서 머리 방향(orientation) 및 위치(position) 트래킹 동작을 시작합니다.

## 자주 쓰는 예시

```matlab
PsychOculusVRCore('Start', oculusPtr);
state = PsychOculusVRCore('GetTrackingState', oculusPtr);
PsychOculusVRCore('Stop', oculusPtr);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `oculusPtr` | Oculus 장치 핸들 | 필수 |

## 주의할 점

- `GetTrackingState`나 `StartRender`로 트래킹 데이터를 읽기 전에 먼저 호출하고, 종료 시 `Stop`으로 중지합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOculusVRCore-Start](https://psychtoolbox.org/docs/PsychOculusVRCore-Start) · 확인: 2026-12-24 · 관련: [PsychOculusVRCore](PsychOculusVRCore.md), [PsychOculusVRCore('Stop')](PsychOculusVRCore-Stop.md), [PsychOculusVRCore('GetTrackingState')](PsychOculusVRCore-GetTrackingState.md)</sub>
