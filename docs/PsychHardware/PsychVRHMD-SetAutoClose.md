# PsychVRHMD('SetAutoClose') — 창 종료 시 HMD 자동 닫힘 모드 설정

HMD 표시용 온스크린 창이 닫힐 때 해당 HMD나 드라이버 전체를 자동으로 닫을지 여부를 설정하는 명령입니다.

## 자주 쓰는 예시

```matlab
PsychVRHMD('SetAutoClose', hmd, 1);  % 창이 닫힐 때 해당 HMD 자동 닫기
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | VR HMD 장치 핸들 | 필수 |
| `mode` | `0`=자동 닫힘 없음(기본), `1`=창 종료 시 해당 HMD 닫기, `2`=모든 HMD 닫기 및 드라이버·런타임 종료 | 필수 (`0`이 초기 기본값) |

## 주의할 점

- 실험 중 오류가 나 `sca`로 창이 닫힐 때 HMD 자원 누수를 막으려면 `mode`를 `1` 또는 `2`로 설정해 두는 것이 편리합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychVRHMD](https://psychtoolbox.org/docs/PsychVRHMD) · 확인: 2026-12-24 · 관련: [PsychVRHMD](PsychVRToolbox/PsychVRHMD.md), [PsychVRHMD('Close')](PsychVRHMD-Close.md)</sub>
