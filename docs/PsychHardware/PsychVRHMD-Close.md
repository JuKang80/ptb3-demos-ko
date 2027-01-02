# PsychVRHMD('Close') — HMD 연결 닫기

지정한 VR HMD 장치를 닫거나, 핸들을 생략한 경우 열려 있는 모든 HMD를 닫고 VR 드라이버를 종료하는 명령입니다.

## 자주 쓰는 예시

```matlab
PsychVRHMD('Close', hmd);  % 특정 HMD 닫기
PsychVRHMD('Close');       % 모든 HMD 닫기 및 드라이버 종료
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | 닫을 VR HMD 장치 핸들 | 모든 HMD 닫고 드라이버 종료 |

## 주의할 점

- `PsychVRHMD('SetAutoClose', hmd, 1)` 또는 `2`를 설정해 두면 온스크린 창이 닫힐 때 자동으로 정리됩니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychVRHMD](https://psychtoolbox.org/docs/PsychVRHMD) · 확인: 2026-12-24 · 관련: [PsychVRHMD](PsychVRToolbox/PsychVRHMD.md), [PsychVRHMD('SetAutoClose')](PsychVRHMD-SetAutoClose.md), [PsychVRHMD('IsOpen')](PsychVRHMD-IsOpen.md)</sub>
