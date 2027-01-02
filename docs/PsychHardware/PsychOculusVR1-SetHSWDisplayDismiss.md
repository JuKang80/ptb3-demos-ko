# PsychOculusVR1('SetHSWDisplayDismiss') — 건강·안전 경고 해제 설정 (하위 호환용)

건강 및 안전 경고(HSW) 해제 방식을 설정하는 인터페이스이지만, `PsychOculusVR1`에서는 사용 중단(deprecated)된 하위 호환용 무동작 명령입니다.

## 자주 쓰는 예시

```matlab
PsychOculusVR1('SetHSWDisplayDismiss', hmd, 1 + 2 + 4);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | Oculus HMD 핸들 | 필수 |
| `dismissTypes` | 경고 해제 방식 플래그(하위 호환용, 무시됨) | `1 + 2 + 4` |

## 주의할 점

- OculusVR 런타임 1.0 이상은 VR 세션 시작마다 건강·안전 경고를 강제로 표시하므로 이 함수는 실제로 아무 동작도 하지 않으며 하위 호환용으로만 존재합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOculusVR1](https://psychtoolbox.org/docs/PsychOculusVR1) · 확인: 2026-12-24 · 관련: [PsychOculusVR1](PsychVRToolbox/PsychOculusVR1.md), [PsychOculusVR('SetHSWDisplayDismiss')](PsychOculusVR-SetHSWDisplayDismiss.md)</sub>
