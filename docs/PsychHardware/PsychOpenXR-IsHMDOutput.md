# PsychOpenXR('IsHMDOutput') — HMD 연결 비디오 출력 확인 (하위 호환용)

`scanout` 구조체가 HMD에 연결된 비디오 출력인지 확인하기 위한 인터페이스이지만, `PsychOpenXR`에서는 사용 중단(deprecated)된 하위 호환용 무동작 명령입니다.

## 자주 쓰는 예시

```matlab
scanout = Screen('ConfigureDisplay', 'Scanout', screenid, outputid);
isOutput = PsychOpenXR('IsHMDOutput', hmd, scanout);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | OpenXR 장치 핸들 | 필수 |
| `scanout` | `Screen('ConfigureDisplay', 'Scanout', screenid, outputid)` 출력 구조체 | 필수 |
| `isOutput` *(반환)* | 호환용 반환값 | — |

## 주의할 점

- `PsychVRHMD`와의 하위 호환을 위해서만 존재하며 `PsychOpenXR`에서는 실제로 아무 동작도 하지 않습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOpenXR](https://psychtoolbox.org/docs/PsychOpenXR) · 확인: 2026-12-24 · 관련: [PsychOpenXR](PsychVRToolbox/PsychOpenXR.md), [PsychVRHMD('IsHMDOutput')](PsychVRHMD-IsHMDOutput.md)</sub>
