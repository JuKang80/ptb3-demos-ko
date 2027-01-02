# PsychOpenHMDVRCore('SetLowPersistence') — 저잔상 모드 설정 (호환용 무동작)

OpenHMD 장치 디스플레이 패널의 저잔상(low persistence) 모드를 설정하는 인터페이스이지만, 현재는 아무 동작도 하지 않습니다.

## 자주 쓰는 예시

```matlab
oldPersistence = PsychOpenHMDVRCore('SetLowPersistence', openhmdPtr, 1);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `openhmdPtr` | OpenHMD 장치 핸들 | 필수 |
| `lowPersistence` | `1`=저잔상 켜기, `0`=끄기(현재 무동작) | 현재 설정만 조회 |
| `oldPersistence` *(반환)* | 이전 저잔상 설정값 | — |

## 주의할 점

- 현재 OpenHMD 저수준 드라이버에서는 저잔상 제어가 구현되어 있지 않아 호출해도 하드웨어 상태가 바뀌지 않습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOpenHMDVRCore-SetLowPersistence](https://psychtoolbox.org/docs/PsychOpenHMDVRCore-SetLowPersistence) · 확인: 2026-12-24 · 관련: [PsychOpenHMDVRCore](PsychOpenHMDVRCore.md), [PsychOpenHMDVR('SetLowPersistence')](PsychOpenHMDVR-SetLowPersistence.md)</sub>
