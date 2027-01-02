# PsychOpenHMDVR('IsHMDOutput') — HMD 연결 비디오 출력 확인

지정한 디스플레이 스캔아웃(`scanout`) 정보가 해당 OpenHMD 장치가 연결된 비디오 출력인지 여부를 반환합니다.

## 자주 쓰는 예시

```matlab
scanout = Screen('ConfigureDisplay', 'Scanout', screenid, outputid);
isOutput = PsychOpenHMDVR('IsHMDOutput', hmd, scanout);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | OpenHMD 핸들 | 필수 |
| `scanout` | `Screen('ConfigureDisplay', 'Scanout', screenid, outputid)`가 반환한 출력 정보 구조체 | 필수 |
| `isOutput` *(반환)* | 해당 출력이 HMD 연결 출력이면 `1`, 아니면 `0` | — |

## 주의할 점

- 멀티 디스플레이 환경에서 비디오 출력을 순회하며 HMD 신호가 연결된 출력을 식별할 때 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOpenHMDVR](https://psychtoolbox.org/docs/PsychOpenHMDVR) · 확인: 2026-12-24 · 관련: [PsychOpenHMDVR](PsychVRToolbox/PsychOpenHMDVR.md), [PsychOpenHMDVR('OpenWindowSetup')](PsychOpenHMDVR-OpenWindowSetup.md), [PsychOpenHMDVR('GetInfo')](PsychOpenHMDVR-GetInfo.md)</sub>
