# PsychOculusVR1('GetEyeShiftVector') — 머리 기준 눈 위치 이동 벡터 조회

로컬 머리·HMD 기준 원점에서 지정한 눈(`eye`)까지의 3D 이동 벡터와 대응하는 `4x4` 이동 행렬을 반환합니다.

## 자주 쓰는 예시

```matlab
[headToEyeShiftv, headToEyeShiftMatrix] = PsychOculusVR1('GetEyeShiftVector', hmd, 0);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | Oculus HMD 핸들 | 필수 |
| `eye` | 눈 인덱스 (`0`=왼쪽 눈, `1`=오른쪽 눈) | 필수 |
| `headToEyeShiftv` *(반환)* | 로컬 머리 기준 프레임에서 해당 눈까지의 3D 이동 벡터 `[tx, ty, tz]` | — |
| `headToEyeShiftMatrix` *(반환)* | `headToEyeShiftv`에 대응하는 `4x4` 이동 변환 행렬 | — |

## 주의할 점

- 전역 머리 자세를 입체 렌더링용 실제 눈 자세로 직접 변환할 때 `PsychOculusVR1('GetEyePose')` 등과 함께 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOculusVR1](https://psychtoolbox.org/docs/PsychOculusVR1) · 확인: 2026-12-24 · 관련: [PsychOculusVR1](PsychVRToolbox/PsychOculusVR1.md), [PsychOculusVR1('GetEyePose')](PsychOculusVR1-GetEyePose.md), [PsychOculusVR1('PrepareRender')](PsychOculusVR1-PrepareRender.md)</sub>
