# PsychOpenXRCore('Open') — OpenXR 장치 연결 열기

OpenXR 장치 연결을 열고 후속 하위 명령에 전달할 핸들과 장치·기능 정보를 반환합니다.

## 자주 쓰는 예시

```matlab
[openxrPtr, modelName, runtimeName, hasEyeTracking, hasHandTracking] = ...
    PsychOpenXRCore('Open', 0);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `deviceIndex` | 열 OpenXR 장치 인덱스(현재 OpenXR-1에서는 `0`만 유효) | `0` |
| `openxrPtr` *(반환)* | 다른 `PsychOpenXRCore` 명령에 넘길 장치 핸들 | — |
| `modelName` *(반환)* | OpenXR 장치 모델 이름 문자열 | — |
| `runtimeName` *(반환)* | OpenXR 런타임 이름 문자열 | — |
| `hasEyeTracking` *(반환)* | 시선 추적 지원 수준(`0`=없음, `1`=기본) | — |
| `hasHandTracking` *(반환)* | 손 추적 지원 수준(`0`=없음, `1`=기본) | — |

## 주의할 점

- 현재 OpenXR-1 사양은 단일 장치만 지원하므로 `deviceIndex`는 `0`만 유효합니다.
- 사용을 마친 장치 핸들은 `PsychOpenXRCore('Close', openxrPtr)`로 닫아 자원을 해제합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOpenXRCore-Open](https://psychtoolbox.org/docs/PsychOpenXRCore-Open) · 확인: 2026-12-24 · 관련: [PsychOpenXRCore](PsychOpenXRCore.md), [PsychOpenXRCore('GetCount')](PsychOpenXRCore-GetCount.md), [PsychOpenXRCore('Close')](PsychOpenXRCore-Close.md)</sub>
