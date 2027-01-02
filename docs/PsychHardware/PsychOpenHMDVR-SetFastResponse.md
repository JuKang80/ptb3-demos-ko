# PsychOpenHMDVR('SetFastResponse') — 빠른 응답 모드 설정 (호환용 무동작)

`'FastResponse'` 모드를 조회·전환하는 인터페이스이지만, 현재 `PsychOpenHMDVR`에서는 구현되지 않아 아무 동작도 하지 않습니다.

## 자주 쓰는 예시

```matlab
oldSetting = PsychOpenHMDVR('SetFastResponse', hmd, 0);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | OpenHMD 핸들 | 필수 |
| `enable` | `0`=끄기, 양수=켜기(현재 미지원) | 현재 설정만 조회 |
| `oldSetting` *(반환)* | 이전 `'FastResponse'` 설정값 | — |

## 주의할 점

- `PsychOpenHMDVR`에서는 지원되지 않으며 다른 VR 드라이버(`PsychVRHMD` 등)와의 코드 호환용으로만 존재합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOpenHMDVR](https://psychtoolbox.org/docs/PsychOpenHMDVR) · 확인: 2026-12-24 · 관련: [PsychOpenHMDVR](PsychVRToolbox/PsychOpenHMDVR.md), [PsychOpenHMDVR('AutoSetupHMD')](PsychOpenHMDVR-AutoSetupHMD.md)</sub>
