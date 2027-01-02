# PsychOculusVR1('OpenWindowSetup') — 창 열기 전 오버라이드 파라미터 계산

`Screen('OpenWindow')` 실행 직전에 Oculus SDK 1.x HMD 표시에 필요한 창 사각형·프레임버퍼·플래그·멀티샘플 오버라이드 파라미터를 계산하고 사전 준비를 수행합니다.

## 자주 쓰는 예시

```matlab
[windowRect, ovrfbOverrideRect, ovrSpecialFlags, ovrMultiSample, screenid] = ...
    PsychOculusVR1('OpenWindowSetup', hmd, screenid, windowRect, ...
                   ovrfbOverrideRect, ovrSpecialFlags, ovrMultiSample);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | Oculus HMD 핸들 | 필수 |
| `screenid` | 대상 디스플레이 스크린 번호 | 필수 |
| `winRect` | 요청한 온스크린 창 사각형 영역 | 필수 |
| `ovrfbOverrideRect`, `ovrSpecialFlags`, `ovrMultiSample` | 프레임버퍼 영역·특수 플래그·멀티샘플링 오버라이드 입력값 | 필수 |
| 반환값 5종 *(반환)* | HMD에 맞게 조정된 `[winRect, ovrfbOverrideRect, ovrSpecialFlags, ovrMultiSample, screenid]` | — |

## 주의할 점

- 일반적으로 사용자가 직접 호출하지 않으며 `PsychImaging('OpenWindow')` 내부 초기화 단계에서 자동 호출됩니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOculusVR1](https://psychtoolbox.org/docs/PsychOculusVR1) · 확인: 2026-12-24 · 관련: [PsychOculusVR1](PsychVRToolbox/PsychOculusVR1.md), [PsychOculusVR1('AutoSetupHMD')](PsychOculusVR1-AutoSetupHMD.md), [PsychOculusVR1('GetPanelFitterParameters')](PsychOculusVR1-GetPanelFitterParameters.md)</sub>
