# PsychOpenHMDVR('SetHSWDisplayDismiss') — 건강·안전 경고 해제 방식 설정

건강 및 안전 경고 표시(HSW, Health and Safety Warning)를 비활성화하거나 사용자가 해제할 수 있는 입력 방식을 지정합니다.

## 자주 쓰는 예시

```matlab
PsychOpenHMDVR('SetHSWDisplayDismiss', hmd, 1 + 2 + 4);   % 키보드·마우스·VR 컨트롤러 버튼으로 해제
PsychOpenHMDVR('SetHSWDisplayDismiss', hmd, -1);          % 건강·안전 경고 비활성화
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | OpenHMD 핸들 | 필수 |
| `dismissTypes` | `-1`=경고 비활성화, `0` 이상=해제 방식 플래그 합 (`+0`=타임아웃 대기, `+1`=키보드 입력, `+2`=마우스 클릭·탭, `+4`=연결된 VR 컨트롤러 버튼) | `1 + 2 + 4` |

## 주의할 점

- `dismissTypes=0`일 때 타임아웃이 없으면 경고가 자동으로 사라지지 않고 무기한 대기할 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOpenHMDVR](https://psychtoolbox.org/docs/PsychOpenHMDVR) · 확인: 2026-12-24 · 관련: [PsychOpenHMDVR](PsychVRToolbox/PsychOpenHMDVR.md), [PsychOpenHMDVR('AutoSetupHMD')](PsychOpenHMDVR-AutoSetupHMD.md)</sub>
