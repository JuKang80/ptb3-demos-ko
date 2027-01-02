# PsychOculusVR1('IsHMDOutput') — HMD 연결 비디오 출력 확인 (하위 호환용)

`scanout` 구조체가 HMD에 연결된 비디오 출력인지 확인하기 위한 함수이지만, `PsychOculusVR1`에서는 사용 중단(deprecated)된 호환용 무동작 명령입니다.

## 자주 쓰는 예시

```matlab
scanout = Screen('ConfigureDisplay', 'Scanout', screenid, outputid);
isOutput = PsychOculusVR1('IsHMDOutput', hmd, scanout);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | Oculus HMD 핸들 | 필수 |
| `scanout` | `Screen('ConfigureDisplay', 'Scanout', screenid, outputid)` 출력 구조체 | 필수 |
| `isOutput` *(반환)* | 호환용 반환값 | — |

## 주의할 점

- 구버전 Oculus 드라이버(`PsychOculusVR`) 및 `PsychVRHMD`와의 하위 호환을 위해서만 유지되며 실제로는 아무 동작도 하지 않습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOculusVR1](https://psychtoolbox.org/docs/PsychOculusVR1) · 확인: 2026-12-24 · 관련: [PsychOculusVR1](PsychVRToolbox/PsychOculusVR1.md), [PsychOculusVR('IsHMDOutput')](PsychOculusVR-IsHMDOutput.md), [PsychVRHMD('IsHMDOutput')](PsychVRHMD-IsHMDOutput.md)</sub>
