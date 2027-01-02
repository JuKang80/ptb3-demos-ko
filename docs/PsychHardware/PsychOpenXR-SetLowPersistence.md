# PsychOpenXR('SetLowPersistence') — LowPersistence 모드 설정 (하위 호환용)

LowPersistence 모드의 이전 설정을 반환하고 켜거나 끄는 인터페이스이지만, `PsychOpenXR`에서는 사용 중단(deprecated)된 하위 호환용 무동작 명령입니다.

## 자주 쓰는 예시

```matlab
oldSetting = PsychOpenXR('SetLowPersistence', hmd, 1);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | OpenXR 장치 핸들 | 필수 |
| `enable` | LowPersistence 모드 활성화 여부(`1`=켜기, `0`=끄기; 하위 호환용, 무시됨) | 현재 설정 반환 |

## 주의할 점

- `PsychVRHMD`와의 하위 호환을 위해서만 유지되며 `PsychOpenXR`에서는 실제로 아무 동작도 하지 않습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOpenXR](https://psychtoolbox.org/docs/PsychOpenXR) · 확인: 2026-12-24 · 관련: [PsychOpenXR](PsychVRToolbox/PsychOpenXR.md), [PsychVRHMD('SetLowPersistence')](PsychVRHMD-SetLowPersistence.md)</sub>
