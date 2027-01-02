# PsychOpenHMDVR('SetAutoClose') — 창 닫힘 시 HMD 자동 종료 모드 설정

HMD 표시용 온스크린 창이 닫힐 때 OpenHMD 장치와 런타임을 자동으로 정리할지 여부를 설정합니다.

## 자주 쓰는 예시

```matlab
PsychOpenHMDVR('SetAutoClose', hmd, 1);   % 창이 닫힐 때 해당 HMD 자동 닫기
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | OpenHMD 핸들 | 필수 |
| `mode` | `0`=자동 종료 안 함(기본값), `1`=해당 HMD 닫기, `2`=모든 HMD 닫기 및 OpenHMD 런타임 완전 종료 | 필수 |

## 주의할 점

- `AutoSetupHMD`로 연 경우 창 종료 시 자동 닫기가 설정되며, 수동 `Open` 흐름에서 자동 정리가 필요할 때 호출합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOpenHMDVR](https://psychtoolbox.org/docs/PsychOpenHMDVR) · 확인: 2026-12-24 · 관련: [PsychOpenHMDVR](PsychVRToolbox/PsychOpenHMDVR.md), [PsychOpenHMDVR('Close')](PsychOpenHMDVR-Close.md), [PsychOpenHMDVR('AutoSetupHMD')](PsychOpenHMDVR-AutoSetupHMD.md)</sub>
