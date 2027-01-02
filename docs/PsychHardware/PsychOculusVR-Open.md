# PsychOculusVR('Open') — 인덱스로 Oculus HMD 열기

지정한 인덱스의 Oculus HMD 장치를 열고, 이후 렌더링·트래킹 명령에서 사용할 핸들 `hmd`를 반환합니다.

## 자주 쓰는 예시

```matlab
hmd = PsychOculusVR('Open', 0);
PsychOculusVR('SetupRenderingParameters', hmd, 'Tracked3DVR');
PsychOculusVR('Close', hmd);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `deviceIndex` | 열려는 Oculus HMD 장치 인덱스 (`0`부터 시작) | 첫 감지 장치 |
| 추가 옵션 (`...`) | 저수준 `PsychOculusVRCore('Open')`에 전달하는 추가 파라미터 | 기본값 사용 |
| `hmd` *(반환)* | 열린 Oculus HMD 핸들 | — |

## 주의할 점

- 대부분의 실험에서는 `Open`과 렌더링 설정을 한 번에 처리하는 `PsychOculusVR('AutoSetupHMD')`가 더 간편합니다.
- 추가 저수준 옵션의 상세 사양은 `PsychOculusVRCore('Open')` 문서를 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOculusVR](https://psychtoolbox.org/docs/PsychOculusVR) · 확인: 2026-12-24 · 관련: [PsychOculusVR](PsychVRToolbox/PsychOculusVR.md), [PsychOculusVR('AutoSetupHMD')](PsychOculusVR-AutoSetupHMD.md), [PsychOculusVR('Close')](PsychOculusVR-Close.md), [PsychOculusVRCore('Open')](PsychOculusVRCore-Open.md)</sub>
