# PsychVRHMD('IsHMDOutput') — 지정 비디오 출력이 HMD인지 판별

`Screen('ConfigureDisplay', 'Scanout', ...)`으로 조회한 `scanout` 구조체가 해당 HMD에 연결된 비디오 출력인지 확인해 `1` 또는 `0`을 반환하는 명령입니다.

## 자주 쓰는 예시

```matlab
scanout = Screen('ConfigureDisplay', 'Scanout', screenNumber, 0);
isOutput = PsychVRHMD('IsHMDOutput', hmd, scanout);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | VR HMD 장치 핸들 | 필수 |
| `scanout` | `Screen('ConfigureDisplay', 'Scanout', screenid, outputid)` 반환 구조체 | 필수 |

## 주의할 점

- 여러 디스플레이 출력이 연결된 시스템에서 HMD에 신호를 보내는 비디오 출력을 프로그래밍 방식으로 탐색할 때 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychVRHMD](https://psychtoolbox.org/docs/PsychVRHMD) · 확인: 2026-12-24 · 관련: [PsychVRHMD](PsychVRToolbox/PsychVRHMD.md), [ConfigureDisplay](../Screen/ConfigureDisplay.md)</sub>
