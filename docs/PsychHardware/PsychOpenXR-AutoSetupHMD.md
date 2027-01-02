# PsychOpenXR('AutoSetupHMD') — OpenXR VR·AR·XR 장치 자동 설정

OpenXR 지원 장치를 열어 권장 렌더링·표시 파라미터를 구성하고, `PsychImaging('AddTask', ...)` 이미징 파이프라인 설정을 자동으로 추가합니다.

## 자주 쓰는 예시

```matlab
PsychImaging('PrepareConfiguration');
hmd = PsychOpenXR('AutoSetupHMD', 'Tracked3DVR', 'Float16Display Eyetracking Handtracking', 1);
[window, windowRect] = PsychImaging('OpenWindow', screenid);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `basicTask` | 작업 모드 (`'Tracked3DVR'`=헤드 트래킹 3D, `'Stereoscopic'`=트래킹 없는 입체, `'Monoscopic'`=단안 표시) | `'Tracked3DVR'` |
| `basicRequirements` | 공백 구분 요구사항 (`'ForceSize=WxH'`, `'Float16Display'`, `'ForbidMultiThreading'`, `'Use2DViewsWhen3DStopped'`, `'2DViewDistMeters=d'`, `'DontCareAboutVisualGlitchesWhenStopped'`, `'TimingSupport'`/`'NoTimingSupport'`, `'TimestampingSupport'`/`'NoTimestampingSupport'`, `'Eyetracking'`, `'Handtracking'`) | 없음 |
| `basicQuality` | 품질·연산량 절충 수준 (`0`=최저 품질·최소 부하 ~ `1`=최고 품질·최대 부하) | `0` |
| `deviceIndex` | 열려는 OpenXR 장치 인덱스(현재 호스트당 1대 지원) | 첫 감지 장치 |
| `hmd` *(반환)* | 초기화된 OpenXR 핸들(연결된 장치가 없으면 `[]`) | — |

## 주의할 점

- 온스크린 창이 닫히면 장치 연결도 자동 종료되며, `'Float16Display'` 생략 시 8 bpc sRGB(감마 약 2.2) 형식을 사용합니다.
- 신뢰할 수 있는 고정밀 제시 타이밍·타임스탬핑(`'TimingSupport'`·`'TimestampingSupport'`)은 Linux 오픈소스 Monado 런타임 환경에서만 안정적으로 제공됩니다.
- `'Eyetracking'`·`'Handtracking'` 활성화 후에는 `GetInfo`의 `eyeTrackingSupported`·`articulatedHandTrackingSupported`를 확인하고 `PrepareRender`의 `reqmask`에 `+4`·`+8`을 전달해 데이터를 읽습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOpenXR](https://psychtoolbox.org/docs/PsychOpenXR) · 확인: 2026-12-24 · 관련: [PsychOpenXR](PsychVRToolbox/PsychOpenXR.md), [PsychOpenXR('PrepareRender')](PsychOpenXR-PrepareRender.md), [PsychOpenXR('GetInfo')](PsychOpenXR-GetInfo.md), [PsychOpenXR('Close')](PsychOpenXR-Close.md)</sub>
