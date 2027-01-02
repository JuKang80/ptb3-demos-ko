# PsychOpenXR('SetAutoClose') — 창 닫힘 시 OpenXR 장치 자동 종료 설정

장치 표시용 온스크린 창이 닫힐 때 OpenXR 장치와 런타임을 자동으로 정리할지 여부를 설정합니다.

## 자주 쓰는 예시

```matlab
PsychOpenXR('SetAutoClose', hmd, 1);   % 창이 닫힐 때 해당 OpenXR 장치 자동 닫기
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | OpenXR 장치 핸들 | 필수 |
| `mode` | `0`=자동 종료 안 함(기본값), `1`=해당 장치 닫기, `2`=모든 HMD 닫기 및 OpenXR 런타임 완전 종료 | 필수 |

## 주의할 점

- `AutoSetupHMD`로 연 경우 창 종료 시 자동 닫기가 설정되며, 수동 `Open` 흐름에서 자동 정리가 필요할 때 호출합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOpenXR](https://psychtoolbox.org/docs/PsychOpenXR) · 확인: 2026-12-24 · 관련: [PsychOpenXR](PsychVRToolbox/PsychOpenXR.md), [PsychOpenXR('Close')](PsychOpenXR-Close.md), [PsychOpenXR('AutoSetupHMD')](PsychOpenXR-AutoSetupHMD.md)</sub>
