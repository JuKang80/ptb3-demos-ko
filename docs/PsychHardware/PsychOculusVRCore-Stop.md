# PsychOculusVRCore('Stop') — 머리 추적 중지

실행 중인 Oculus 장치의 머리 방향·위치 트래킹 동작을 중지합니다.

## 자주 쓰는 예시

```matlab
PsychOculusVRCore('Stop', oculusPtr);
PsychOculusVRCore('Close', oculusPtr);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `oculusPtr` | Oculus 장치 핸들 | 필수 |

## 주의할 점

- `Stop`은 트래킹만 중지하며 장치 핸들은 유지합니다. 장치 연결을 완전히 해제하려면 `Close`를 호출합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOculusVRCore-Stop](https://psychtoolbox.org/docs/PsychOculusVRCore-Stop) · 확인: 2026-12-24 · 관련: [PsychOculusVRCore](PsychOculusVRCore.md), [PsychOculusVRCore('Start')](PsychOculusVRCore-Start.md), [PsychOculusVRCore('Close')](PsychOculusVRCore-Close.md)</sub>
