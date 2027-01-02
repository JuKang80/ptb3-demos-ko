# PsychVRHMD('IsOpen') — HMD 열림 상태 확인

지정한 핸들 `hmd`가 현재 열려 있는 HMD 장치인지 확인해 `1`(열림) 또는 `0`(닫힘)을 반환하는 명령입니다.

## 자주 쓰는 예시

```matlab
if PsychVRHMD('IsOpen', hmd)
    PsychVRHMD('Close', hmd);
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | 상태를 확인할 VR HMD 장치 핸들 | 필수 |

## 주의할 점

- 예외 처리 블록에서 이미 닫힌 HMD를 중복으로 닫지 않도록 상태를 점검할 때 유용합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychVRHMD](https://psychtoolbox.org/docs/PsychVRHMD) · 확인: 2026-12-24 · 관련: [PsychVRHMD](PsychVRToolbox/PsychVRHMD.md), [PsychVRHMD('Close')](PsychVRHMD-Close.md)</sub>
