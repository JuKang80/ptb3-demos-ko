# PsychOculusVR1('StringProperty') — 문자열 속성 조회·설정

지정한 Oculus HMD에서 `OVR.KEY_XXX` 이름의 문자열 속성 값을 조회하고, 선택적으로 새 문자열 값을 설정합니다.

## 자주 쓰는 예시

```matlab
global OVR;
userName = PsychOculusVR1('StringProperty', hmd, OVR.KEY_USER, 'Unknown');
oldGender = PsychOculusVR1('StringProperty', hmd, OVR.KEY_GENDER, 'Unknown', 'Female');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | Oculus HMD 핸들 | 필수 |
| `property` | `OVR.KEY_USER`, `OVR.KEY_NAME`, `OVR.KEY_GENDER`, `OVR.KEY_DEFAULT_GENDER` 등 속성 키 문자열 | 필수 |
| `defaultString` | 속성이 아직 없거나 값이 비어 있을 때 반환할 기본 문자열 | 없음 |
| `newString` | 새로 설정할 문자열 값 | 현재 값만 조회 |
| `oldString` *(반환)* | 변경 전 문자열 속성 값 | — |

## 주의할 점

- Oculus SDK 1.11 기준 지원 문자열 속성은 `KEY_USER`(사용자 이름), `KEY_NAME`(이름), `KEY_GENDER`(`'Male'`·`'Female'`·`'Unknown'`), `KEY_DEFAULT_GENDER`(`'Unknown'`)입니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOculusVR1](https://psychtoolbox.org/docs/PsychOculusVR1) · 확인: 2026-12-24 · 관련: [PsychOculusVR1](PsychVRToolbox/PsychOculusVR1.md), [PsychOculusVR1('FloatsProperty')](PsychOculusVR1-FloatsProperty.md), [PsychOculusVR1('GetInfo')](PsychOculusVR1-GetInfo.md)</sub>
