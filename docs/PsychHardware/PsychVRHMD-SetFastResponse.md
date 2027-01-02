# PsychVRHMD('SetFastResponse') — FastResponse 모드 조회·전환

OLED 오버드라이브 등 FastResponse 모드의 이전 설정을 반환하고, 실행 중 모드를 켜거나 끄고 전략을 전환하는 명령입니다.

## 자주 쓰는 예시

```matlab
oldSetting = PsychVRHMD('SetFastResponse', hmd, 1);  % FastResponse 활성화
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | VR HMD 장치 핸들 | 필수 |
| `enable` | `0`=끄기, `1` 이상=켜기(드라이버별 전략 선택, 예: Oculus Rift `1`/`2`/`3`) | 현재 설정만 조회 |

## 주의할 점

- FastResponse를 사용하려면 HMD 세션 시작 시점에 미리 요청해 드라이버가 준비 작업을 수행하도록 해야 하며, 이후 런타임에 이 명령으로 전환할 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychVRHMD](https://psychtoolbox.org/docs/PsychVRHMD) · 확인: 2026-12-24 · 관련: [PsychVRHMD](PsychVRToolbox/PsychVRHMD.md), [PsychVRHMD('SetLowPersistence')](PsychVRHMD-SetLowPersistence.md), [PsychVRHMD('SetTimeWarp')](PsychVRHMD-SetTimeWarp.md)</sub>
