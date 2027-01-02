# PsychOpenXR('SetHSWDisplayDismiss') — 건강·안전 경고 해제 설정 (하위 호환용)

건강 및 안전 경고 표시(HSW) 해제 방식을 설정하는 인터페이스이지만, `PsychOpenXR`에서는 사용 중단(deprecated)된 하위 호환용 무동작 명령입니다.

## 자주 쓰는 예시

```matlab
PsychOpenXR('SetHSWDisplayDismiss', hmd, 1 + 2 + 4);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | OpenXR 장치 핸들 | 필수 |
| `dismissTypes` | 경고 해제 방식 플래그(하위 호환용, 무시됨) | `1 + 2 + 4` |

## 주의할 점

- `PsychVRHMD`와의 하위 호환을 위해서만 유지되며 `PsychOpenXR`에서는 실제로 아무 동작도 하지 않습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOpenXR](https://psychtoolbox.org/docs/PsychOpenXR) · 확인: 2026-12-24 · 관련: [PsychOpenXR](PsychVRToolbox/PsychOpenXR.md), [PsychVRHMD('SetHSWDisplayDismiss')](PsychVRHMD-SetHSWDisplayDismiss.md)</sub>
