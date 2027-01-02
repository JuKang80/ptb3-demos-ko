# PsychOpenHMDVRCore('Stop') — 머리 추적 중지

실행 중인 OpenHMD 장치의 머리 방향·위치 트래킹 동작을 중지합니다.

## 자주 쓰는 예시

```matlab
PsychOpenHMDVRCore('Stop', openhmdPtr);
PsychOpenHMDVRCore('Close', openhmdPtr);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `openhmdPtr` | OpenHMD 장치 핸들 | 필수 |

## 주의할 점

- `Stop`은 트래킹만 중지하며 장치 연결은 유지합니다. 연결을 해제하려면 `Close`를 호출합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOpenHMDVRCore-Stop](https://psychtoolbox.org/docs/PsychOpenHMDVRCore-Stop) · 확인: 2026-12-24 · 관련: [PsychOpenHMDVRCore](PsychOpenHMDVRCore.md), [PsychOpenHMDVRCore('Start')](PsychOpenHMDVRCore-Start.md), [PsychOpenHMDVRCore('Close')](PsychOpenHMDVRCore-Close.md)</sub>
