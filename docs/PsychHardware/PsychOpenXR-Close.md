# PsychOpenXR('Close') — OpenXR 장치 연결 닫기

지정한 OpenXR 장치 연결을 닫으며, 핸들을 생략하면 열린 모든 장치를 닫고 드라이버를 종료합니다.

## 자주 쓰는 예시

```matlab
PsychOpenXR('Close', hmd);   % 특정 장치만 닫기
PsychOpenXR('Close');        % 모든 장치 닫기 및 드라이버 종료
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `hmd` | `Open` 또는 `AutoSetupHMD`로 얻은 OpenXR 장치 핸들 | 모든 장치 종료 및 드라이버 정리 |

## 주의할 점

- `AutoSetupHMD`로 연 경우 온스크린 창이 닫힐 때 자동으로 닫히지만, 수동 `Open`으로 연 경우 종료 시 직접 호출합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOpenXR](https://psychtoolbox.org/docs/PsychOpenXR) · 확인: 2026-12-24 · 관련: [PsychOpenXR](PsychVRToolbox/PsychOpenXR.md), [PsychOpenXR('Open')](PsychOpenXR-Open.md), [PsychOpenXR('SetAutoClose')](PsychOpenXR-SetAutoClose.md), [PsychOpenXR('IsOpen')](PsychOpenXR-IsOpen.md)</sub>
