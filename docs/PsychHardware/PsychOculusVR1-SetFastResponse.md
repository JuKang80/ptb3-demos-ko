# PsychOculusVR1('SetFastResponse') — 빠른 응답 모드 설정 (하위 호환용)

`'FastResponse'` 모드를 조회·전환하는 인터페이스이지만, `PsychOculusVR1`에서는 사용 중단(deprecated)된 하위 호환용 무동작 명령입니다.

## 자주 쓰는 예시

```matlab
oldSetting = PsychOculusVR1('SetFastResponse', hmd, 0);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | Oculus HMD 핸들 | 필수 |
| `enable` | `0`=끄기, 양수=켜기(하위 호환용, 무시됨) | 현재 설정만 조회 |
| `oldSetting` *(반환)* | 이전 설정값(호환용) | — |

## 주의할 점

- 구버전 Oculus 드라이버(`PsychOculusVR`) 및 `PsychVRHMD`와의 하위 호환을 위해서만 유지되며 실제로는 아무 동작도 하지 않습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOculusVR1](https://psychtoolbox.org/docs/PsychOculusVR1) · 확인: 2026-12-24 · 관련: [PsychOculusVR1](PsychVRToolbox/PsychOculusVR1.md), [PsychOculusVR1('PanelOverdriveParameters')](PsychOculusVR1-PanelOverdriveParameters.md), [PsychOculusVR('SetFastResponse')](PsychOculusVR-SetFastResponse.md)</sub>
