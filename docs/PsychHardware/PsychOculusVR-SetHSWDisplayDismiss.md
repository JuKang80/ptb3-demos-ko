# PsychOculusVR('SetHSWDisplayDismiss') — 건강·안전 경고 해제 방식 설정

Oculus HMD의 건강 및 안전 경고 표시(HSW, Health and Safety Warning)를 비활성화하거나 사용자가 해제할 수 있는 입력 방식을 지정합니다.

## 자주 쓰는 예시

```matlab
PsychOculusVR('SetHSWDisplayDismiss', hmd, 1 + 2 + 4);   % 키보드·마우스·HMD 탭으로 해제 허용
PsychOculusVR('SetHSWDisplayDismiss', hmd, -1);          % 건강·안전 경고 비활성화
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | Oculus HMD 핸들 | 필수 |
| `dismissTypes` | `-1`=경고 비활성화, `0` 이상=해제 방식 플래그 합 (`+0`=타임아웃 대기, `+1`=키보드 입력, `+2`=마우스 클릭·탭, `+4`=HMD 가속도계 탭) | `1 + 2 + 4` |

## 주의할 점

- `dismissTypes`를 `0`으로 두면 타임아웃이 없는 경우 경고가 해제되지 않고 무기한 대기할 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOculusVR](https://psychtoolbox.org/docs/PsychOculusVR) · 확인: 2026-12-24 · 관련: [PsychOculusVR](PsychVRToolbox/PsychOculusVR.md), [PsychOculusVRCore('GetHSWState')](PsychOculusVRCore-GetHSWState.md), [PsychOculusVR('AutoSetupHMD')](PsychOculusVR-AutoSetupHMD.md)</sub>
