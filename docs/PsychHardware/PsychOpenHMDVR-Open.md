# PsychOpenHMDVR('Open') — 인덱스로 OpenHMD HMD 열기

지정한 인덱스의 OpenHMD 지원 장치를 열고, 이후 렌더링·트래킹 명령에서 사용할 핸들 `hmd`를 반환합니다.

## 자주 쓰는 예시

```matlab
hmd = PsychOpenHMDVR('Open', 0);
PsychOpenHMDVR('SetupRenderingParameters', hmd, 'Tracked3DVR');
PsychOpenHMDVR('Close', hmd);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `deviceIndex` | 열려는 OpenHMD 장치 인덱스 (`0`부터 시작) | 첫 감지 장치 |
| 추가 옵션 (`...`) | 저수준 `PsychOpenHMDVRCore('Open')`에 전달하는 추가 파라미터 | 기본값 사용 |
| `hmd` *(반환)* | 열린 OpenHMD 핸들 | — |

## 주의할 점

- 일반적인 실험에서는 `Open`과 이미징 파이프라인 구성을 한 번에 처리하는 `PsychOpenHMDVR('AutoSetupHMD')`가 더 간편합니다.
- 저수준 추가 파라미터 사양은 `PsychOpenHMDVRCore('Open')` 문서를 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOpenHMDVR](https://psychtoolbox.org/docs/PsychOpenHMDVR) · 확인: 2026-12-24 · 관련: [PsychOpenHMDVR](PsychVRToolbox/PsychOpenHMDVR.md), [PsychOpenHMDVR('AutoSetupHMD')](PsychOpenHMDVR-AutoSetupHMD.md), [PsychOpenHMDVR('Close')](PsychOpenHMDVR-Close.md), [PsychOpenHMDVRCore('Open')](PsychOpenHMDVRCore-Open.md)</sub>
