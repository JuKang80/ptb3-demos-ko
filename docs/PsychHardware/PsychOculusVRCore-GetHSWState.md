# PsychOculusVRCore('GetHSWState') — 건강·안전 경고 표시 상태 조회·해제

> 📘 원문 번역본: [PsychOculusVRCore('GetHSWState') — 원문 충실 번역](../../docs-full-ko/PsychHardware/PsychOculusVRCore-GetHSWState.md)

Oculus 장치에 건강 및 안전 경고(HSW) 팝업을 표시해야 하는지 확인하고, 선택적으로 사용자가 경고를 닫았음을 런타임에 알립니다.

## 자주 쓰는 예시

```matlab
showHSW = PsychOculusVRCore('GetHSWState', oculusPtr);
if showHSW && KbCheck
    PsychOculusVRCore('GetHSWState', oculusPtr, 1);   % 경고 닫힘 알림
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `oculusPtr` | Oculus 장치 핸들 | 필수 |
| `dismiss` | `1`=사용자가 건강·안전 경고를 해제했음을 런타임에 알림 | 상태만 조회 |
| `showHSW` *(반환)* | 현재 경고 팝업을 표시해야 하면 `1`, 아니면 `0` | — |

## 주의할 점

- 건강·안전 경고 표시는 Oculus VR 라이선스 약관상 필수 요구사항입니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOculusVRCore-GetHSWState](https://psychtoolbox.org/docs/PsychOculusVRCore-GetHSWState) · 확인: 2026-12-24 · 관련: [PsychOculusVRCore](PsychOculusVRCore.md), [PsychOculusVR('SetHSWDisplayDismiss')](PsychOculusVR-SetHSWDisplayDismiss.md)</sub>
