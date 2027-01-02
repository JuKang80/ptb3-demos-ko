# PsychOpenHMDVRCore('Start') — 머리 방향·위치 추적 시작

지정한 OpenHMD 장치에서 머리 방향(orientation) 및 위치(position) 트래킹 동작을 시작합니다.

## 자주 쓰는 예시

```matlab
PsychOpenHMDVRCore('Start', openhmdPtr);
[state, touch] = PsychOpenHMDVRCore('GetTrackingState', openhmdPtr);
PsychOpenHMDVRCore('Stop', openhmdPtr);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `openhmdPtr` | OpenHMD 장치 핸들 | 필수 |

## 주의할 점

- `GetTrackingState`로 트래킹 데이터를 읽기 전에 호출하고, 사용이 끝나면 `Stop`으로 중지합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOpenHMDVRCore-Start](https://psychtoolbox.org/docs/PsychOpenHMDVRCore-Start) · 확인: 2026-12-24 · 관련: [PsychOpenHMDVRCore](PsychOpenHMDVRCore.md), [PsychOpenHMDVRCore('Stop')](PsychOpenHMDVRCore-Stop.md), [PsychOpenHMDVRCore('GetTrackingState')](PsychOpenHMDVRCore-GetTrackingState.md)</sub>
