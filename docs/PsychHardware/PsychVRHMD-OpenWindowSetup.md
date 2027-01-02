# PsychVRHMD('OpenWindowSetup') — 온스크린 창 열기 직전 HMD 파라미터 계산

`Screen('OpenWindow')` 실행 직전에 HMD별 특수 오버라이드 사각형, 플래그, 멀티샘플 설정을 계산하고 사전 준비를 수행하는 내부 연동 명령입니다.

## 자주 쓰는 예시

```matlab
[winRect, ovrfbOverrideRect, ovrSpecialFlags, ovrMultiSample] = ...
    PsychVRHMD('OpenWindowSetup', hmd, screenNumber, winRect, ovrfbOverrideRect, ovrSpecialFlags, ovrMultiSample);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | VR HMD 장치 핸들 | 필수 |
| `screenid` | 창을 열 대상 화면 번호 | 필수 |
| `winRect` | 요청한 창 사각형 좌표 | 필수 |
| `ovrfbOverrideRect` | 프레임버퍼 오버라이드 사각형 | 필수 |
| `ovrSpecialFlags` | `OpenWindow` 특수 플래그 | 필수 |
| `ovrMultiSample` | 멀티샘플링 수준 | 필수 |

## 주의할 점

- 일반적으로 `PsychImaging('OpenWindow', ...)` 내부에서 자동으로 호출되므로 일반 사용자가 직접 호출할 필요는 없습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychVRHMD](https://psychtoolbox.org/docs/PsychVRHMD) · 확인: 2026-12-24 · 관련: [PsychVRHMD](PsychVRToolbox/PsychVRHMD.md), [PsychImaging](../PsychImaging.md), [OpenWindow](../Screen/OpenWindow.md)</sub>
