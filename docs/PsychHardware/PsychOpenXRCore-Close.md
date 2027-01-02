# PsychOpenXRCore('Close') — OpenXR 장치 연결 닫기

열려 있는 OpenXR 장치 연결을 닫고 드라이버 자원을 정리합니다.

## 자주 쓰는 예시

```matlab
PsychOpenXRCore('Close', openxrPtr);
PsychOpenXRCore('Close');   % 열려 있는 모든 OpenXR 장치 닫기
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `openxrPtr` | 닫을 OpenXR 장치 핸들 | 열려 있는 모든 장치 닫기 |

## 주의할 점

- 마지막으로 열려 있던 장치를 닫으면 드라이버가 종료되며 `clear PsychOpenXRCore`와 동일한 정리 작업을 수행합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOpenXRCore-Close](https://psychtoolbox.org/docs/PsychOpenXRCore-Close) · 확인: 2026-12-24 · 관련: [PsychOpenXRCore](PsychOpenXRCore.md), [PsychOpenXRCore('Open')](PsychOpenXRCore-Open.md)</sub>
