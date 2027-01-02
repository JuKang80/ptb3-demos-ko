# PsychOculusVR1('FloatsProperty') — 부동소수점 배열 속성 조회·설정

지정한 Oculus HMD에서 `OVR.KEY_XXX` 이름의 부동소수점 배열 속성 값을 조회하고, 선택적으로 새 값을 설정합니다.

## 자주 쓰는 예시

```matlab
global OVR;
eyeHeight = PsychOculusVR1('FloatsProperty', hmd, OVR.KEY_EYE_HEIGHT);
oldNeck = PsychOculusVR1('FloatsProperty', hmd, OVR.KEY_NECK_TO_EYE_DISTANCE, [0.08, 0.075]);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | Oculus HMD 핸들 | 필수 |
| `property` | `OVR.KEY_PLAYER_HEIGHT`, `OVR.KEY_EYE_HEIGHT`, `OVR.KEY_NECK_TO_EYE_DISTANCE`, `OVR.KEY_EYE_TO_NOSE_DISTANCE` 등 속성 키 문자열 | 필수 |
| `newValues` | 새로 설정할 부동소수점 벡터(미터 단위) | 현재 값만 조회 |
| `oldValues` *(반환)* | 변경 전 속성 값 벡터 | — |

## 주의할 점

- Oculus SDK 1.11 기준 지원 속성은 `KEY_PLAYER_HEIGHT`(`Height`), `KEY_EYE_HEIGHT`(`Height`), `KEY_NECK_TO_EYE_DISTANCE`(`[horizontal, vertical]`), `KEY_EYE_TO_NOSE_DISTANCE`(`[horizontal, vertical]`)이며 모두 미터(m) 단위입니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOculusVR1](https://psychtoolbox.org/docs/PsychOculusVR1) · 확인: 2026-12-24 · 관련: [PsychOculusVR1](PsychVRToolbox/PsychOculusVR1.md), [PsychOculusVR1('StringProperty')](PsychOculusVR1-StringProperty.md), [PsychOculusVR1('GetInfo')](PsychOculusVR1-GetInfo.md)</sub>
