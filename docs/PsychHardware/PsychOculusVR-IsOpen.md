# PsychOculusVR('IsOpen') — Oculus HMD 열림 상태 확인

전달한 핸들 `hmd`가 현재 열려 있는 유효한 Oculus HMD를 가리키는지 여부를 반환합니다.

## 자주 쓰는 예시

```matlab
if PsychOculusVR('IsOpen', hmd)
    PsychOculusVR('Close', hmd);
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | 확인할 Oculus HMD 핸들 | 필수 |
| `isOpen` *(반환)* | 열려 있는 HMD이면 `1`, 닫혔거나 유효하지 않으면 `0` | — |

## 주의할 점

- `AutoSetupHMD` 등으로 자동 닫기가 켜진 상태에서 안전하게 정리 로직을 분기할 때 유용합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOculusVR](https://psychtoolbox.org/docs/PsychOculusVR) · 확인: 2026-12-24 · 관련: [PsychOculusVR](PsychVRToolbox/PsychOculusVR.md), [PsychOculusVR('Open')](PsychOculusVR-Open.md), [PsychOculusVR('Close')](PsychOculusVR-Close.md)</sub>
