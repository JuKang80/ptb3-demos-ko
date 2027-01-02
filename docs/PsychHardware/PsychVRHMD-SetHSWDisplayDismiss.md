# PsychVRHMD('SetHSWDisplayDismiss') — 건강·안전 경고 해제 방식 설정

VR HMD 시작 시 표시되는 건강 및 안전 경고(HSW) 화면을 비활성화하거나 사용자가 해제할 수 있는 입력 방식 조합을 설정하는 명령입니다.

## 자주 쓰는 예시

```matlab
PsychVRHMD('SetHSWDisplayDismiss', hmd, 1 + 2 + 4);  % 키보드·마우스·HMD 탭으로 해제 허용
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | VR HMD 장치 핸들 | 필수 |
| `dismissTypes` | `-1`=비활성화, `0`=시간 제한만, `+1`=키보드, `+2`=마우스 클릭/탭, `+4`=HMD 가속도계 탭(합산 가능) | `1 + 2 + 4` |

## 주의할 점

- `dismissTypes`를 `0`으로 두고 런타임 시간 제한도 없으면 경고가 계속 유지되므로, 참가자 입력으로 해제할 수 있게 플래그를 조합하는 것이 일반적입니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychVRHMD](https://psychtoolbox.org/docs/PsychVRHMD) · 확인: 2026-12-24 · 관련: [PsychVRHMD](PsychVRToolbox/PsychVRHMD.md), [PsychOpenXR('SetHSWDisplayDismiss')](PsychOpenXR-SetHSWDisplayDismiss.md)</sub>
