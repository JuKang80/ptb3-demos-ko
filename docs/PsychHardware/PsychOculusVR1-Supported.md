# PsychOculusVR1('Supported') — Oculus SDK 1.x 드라이버 동작 여부 확인

Oculus SDK 1.x 런타임 라이브러리 초기화와 VR 서버 프로세스 연결이 정상인지 확인해 지원 여부를 반환합니다.

## 자주 쓰는 예시

```matlab
if PsychOculusVR1('Supported')
    hmd = PsychOculusVR1('AutoSetupHMD', 'Tracked3DVR');
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| 없음 | 별도 입력 인자 없음 | — |
| `isSupported` *(반환)* | 드라이버가 정상 동작하면 `1`, 런타임 미설치 또는 서버 미실행 시 `0` | — |

## 주의할 점

- Oculus 런타임 라이브러리가 설치되지 않았거나 VR 서버 프로세스가 실행 중이 아니면 `0`을 반환합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOculusVR1](https://psychtoolbox.org/docs/PsychOculusVR1) · 확인: 2026-12-24 · 관련: [PsychOculusVR1](PsychVRToolbox/PsychOculusVR1.md), [PsychOculusVR1('AutoSetupHMD')](PsychOculusVR1-AutoSetupHMD.md), [PsychOculusVR1('Open')](PsychOculusVR1-Open.md)</sub>
