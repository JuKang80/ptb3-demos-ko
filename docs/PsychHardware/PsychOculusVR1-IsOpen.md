# PsychOculusVR1('IsOpen') — Oculus SDK 1.x HMD 열림 상태 확인

전달한 핸들 `hmd`가 현재 열려 있는 유효한 Oculus HMD를 가리키는지 여부를 반환합니다.

## 자주 쓰는 예시

```matlab
if PsychOculusVR1('IsOpen', hmd)
    PsychOculusVR1('Close', hmd);
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | 확인할 Oculus HMD 핸들 | 필수 |
| `isOpen` *(반환)* | 열려 있는 HMD이면 `1`, 아니면 `0` | — |

## 주의할 점

- 자동 종료(`SetAutoClose`)가 활성화된 환경에서 중복 `Close`를 피하거나 장치 상태를 점검할 때 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOculusVR1](https://psychtoolbox.org/docs/PsychOculusVR1) · 확인: 2026-12-24 · 관련: [PsychOculusVR1](PsychVRToolbox/PsychOculusVR1.md), [PsychOculusVR1('Open')](PsychOculusVR1-Open.md), [PsychOculusVR1('Close')](PsychOculusVR1-Close.md)</sub>
