# PsychOculusVR1('SetHUDState') — 성능 정보 HUD 모드 설정

Oculus VR 컴포지터에 내장된 성능·타이밍 헤드업 디스플레이(HUD)의 표시 모드를 설정합니다.

## 자주 쓰는 예시

```matlab
PsychOculusVR1('SetHUDState', hmd, 1);   % 성능 요약 HUD 표시
PsychOculusVR1('SetHUDState', hmd, 0);   % HUD 끄기
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | Oculus HMD 핸들 | 필수 |
| `mode` | `0`=꺼짐, `1`=성능 요약, `2`=지연 타이밍, `3`=앱 렌더 타이밍, `4`=컴포지터 렌더 타이밍, `5`=버전 정보, `6`=ASW 통계 | 필수 |

## 주의할 점

- HUD를 켜면 VR 컴포지터가 HMD 화면 위에 실시간으로 성능 지표를 자동 갱신해 표시하므로, 실험 본 세션에서는 반드시 `mode=0`으로 끕니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOculusVR1](https://psychtoolbox.org/docs/PsychOculusVR1) · 확인: 2026-12-24 · 관련: [PsychOculusVR1](PsychVRToolbox/PsychOculusVR1.md), [PsychOculusVR1('GetPerformanceStats')](PsychOculusVR1-GetPerformanceStats.md)</sub>
