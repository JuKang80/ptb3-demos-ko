# PsychOpenHMDVR('SetTimeWarp') — 타임워프 모드 설정 (하위 호환용)

`'TimeWarp'` 모드의 이전 설정을 반환하지만, `PsychOpenHMDVR`에서는 사용 중단(deprecated)된 무동작 명령으로 항상 `0`(비활성화)을 반환합니다.

## 자주 쓰는 예시

```matlab
oldSetting = PsychOpenHMDVR('SetTimeWarp', hmd, 0);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | OpenHMD 핸들 | 필수 |
| `enable` | `1`=켜기, `0`=끄기(무시됨) | 현재 설정만 조회 |
| `oldSetting` *(반환)* | 항상 `0`(비활성화) | — |

## 주의할 점

- `PsychVRHMD`와의 인터페이스 호환을 위해서만 유지되며 실제로는 아무 동작도 하지 않습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOpenHMDVR](https://psychtoolbox.org/docs/PsychOpenHMDVR) · 확인: 2026-12-24 · 관련: [PsychOpenHMDVR](PsychVRToolbox/PsychOpenHMDVR.md), [PsychVRHMD('SetTimeWarp')](PsychVRHMD-SetTimeWarp.md)</sub>
