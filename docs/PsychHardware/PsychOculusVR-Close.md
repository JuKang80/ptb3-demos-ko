# PsychOculusVR('Close') — Oculus HMD 연결 닫기

지정한 Oculus HMD 장치 연결을 닫고 자원을 해제하며, 핸들을 생략하면 열린 모든 HMD를 닫고 드라이버를 종료합니다.

## 자주 쓰는 예시

```matlab
PsychOculusVR('Close', hmd);   % 특정 HMD만 닫기
PsychOculusVR('Close');        % 모든 HMD 닫기 및 드라이버 종료
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | `Open` 또는 `AutoSetupHMD`로 얻은 Oculus HMD 핸들 | 모든 HMD 종료 및 드라이버 정리 |

## 주의할 점

- `AutoSetupHMD`로 연 경우 온스크린 창을 닫을 때 자동으로 닫히지만, 수동으로 `Open`한 경우 세션 종료 시 직접 호출해야 합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOculusVR](https://psychtoolbox.org/docs/PsychOculusVR) · 확인: 2026-12-24 · 관련: [PsychOculusVR](PsychVRToolbox/PsychOculusVR.md), [PsychOculusVR('Open')](PsychOculusVR-Open.md), [PsychOculusVR('SetAutoClose')](PsychOculusVR-SetAutoClose.md), [PsychOculusVR('IsOpen')](PsychOculusVR-IsOpen.md)</sub>
