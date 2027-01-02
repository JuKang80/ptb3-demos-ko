# PsychOpenXR('PanelOverdriveParameters') — 패널 오버드라이브 파라미터 (하위 호환용)

패널 오버드라이브 파라미터를 조회·설정하는 인터페이스이지만, `PsychOpenXR`에서는 사용 중단(deprecated)된 하위 호환용 무동작 명령입니다.

## 자주 쓰는 예시

```matlab
oldSettings = PsychOpenXR('PanelOverdriveParameters', hmd);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | OpenXR 장치 핸들 | 필수 |
| `newparams` | 오버드라이브 파라미터(하위 호환용, 무시됨) | 현재 설정만 조회 |
| `oldSettings` *(반환)* | 이전 설정값(호환용) | — |

## 주의할 점

- `PsychVRHMD`와의 하위 호환을 위해서만 유지되며 `PsychOpenXR`에서는 실제로 아무 동작도 하지 않습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOpenXR](https://psychtoolbox.org/docs/PsychOpenXR) · 확인: 2026-12-24 · 관련: [PsychOpenXR](PsychVRToolbox/PsychOpenXR.md), [PsychOpenXR('SetFastResponse')](PsychOpenXR-SetFastResponse.md)</sub>
