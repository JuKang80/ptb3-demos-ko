# PsychVRHMD('SetTimeWarp') — TimeWarp 모드 조회·전환

렌더링 직후 최신 머리 회전 자세로 화면을 보정하는 TimeWarp 모드의 이전 설정을 반환하고 런타임에 켜거나(`1`) 끄는(`0`) 명령입니다.

## 자주 쓰는 예시

```matlab
oldSetting = PsychVRHMD('SetTimeWarp', hmd, 1);  % TimeWarp 켜기
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | VR HMD 장치 핸들 | 필수 |
| `enable` | `1`=켜기, `0`=끄기 | 현재 설정만 조회 |

## 주의할 점

- TimeWarp를 사용하려면 HMD 세션 시작 시점에 미리 활성화 요청을 해 드라이버가 필요한 준비를 마친 상태여야 하며, 그 후 이 명령으로 실행 중 전환이 가능합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychVRHMD](https://psychtoolbox.org/docs/PsychVRHMD) · 확인: 2026-12-24 · 관련: [PsychVRHMD](PsychVRToolbox/PsychVRHMD.md), [PsychOpenXR('SetTimeWarp')](PsychOpenXR-SetTimeWarp.md), [PsychVRHMD('SetFastResponse')](PsychVRHMD-SetFastResponse.md)</sub>
