# PsychOpenHMDVR('IsOpen') — OpenHMD HMD 열림 상태 확인

전달한 핸들 `hmd`가 현재 열려 있는 유효한 OpenHMD 장치를 가리키는지 여부를 반환합니다.

## 자주 쓰는 예시

```matlab
if PsychOpenHMDVR('IsOpen', hmd)
    PsychOpenHMDVR('Close', hmd);
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | 확인할 OpenHMD 핸들 | 필수 |
| `isOpen` *(반환)* | 열려 있는 HMD이면 `1`, 아니면 `0` | — |

## 주의할 점

- 자동 종료(`SetAutoClose`)가 켜진 세션에서 안전하게 정리 코드를 분기할 때 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOpenHMDVR](https://psychtoolbox.org/docs/PsychOpenHMDVR) · 확인: 2026-12-24 · 관련: [PsychOpenHMDVR](PsychVRToolbox/PsychOpenHMDVR.md), [PsychOpenHMDVR('Open')](PsychOpenHMDVR-Open.md), [PsychOpenHMDVR('Close')](PsychOpenHMDVR-Close.md)</sub>
