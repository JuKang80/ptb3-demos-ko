# PsychOpenHMDVR('AutoSetupHMD') — OpenHMD 기반 HMD 자동 설정

OpenHMD가 지원하는 HMD를 열어 권장 렌더링·표시 파라미터를 구성하고, `PsychImaging('AddTask', ...)` 이미징 파이프라인 설정을 자동으로 추가합니다.

## 자주 쓰는 예시

```matlab
PsychImaging('PrepareConfiguration');
hmd = PsychOpenHMDVR('AutoSetupHMD', 'Tracked3DVR', 'ForceSize=2200x1200', 1);
[window, windowRect] = PsychImaging('OpenWindow', screenid);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `basicTask` | 작업 모드 (`'Tracked3DVR'`=헤드 트래킹 3D, `'Stereoscopic'`=트래킹 없는 입체, `'Monoscopic'`=단안 표시) | `'Tracked3DVR'` |
| `basicRequirements` | 공백 구분 요구사항 (`'ForceSize=WxH'`, `'PerEyeFOV'`, `'TimingSupport'`; `'LowPersistence'`·`'FastResponse'`·`'TimeWarp'`는 호환용 무동작) | 없음 |
| `basicQuality` | 품질·연산량 절충 수준 (`0`=최저 품질·최소 부하 ~ `1`=최고 품질·최대 부하) | `0` |
| `deviceIndex` | 열려는 HMD 인덱스 | 첫 감지 장치(없으면 시뮬레이션 HMD) |
| `hmd` *(반환)* | 초기화된 OpenHMD 핸들 | — |

## 주의할 점

- HMD용 온스크린 창이 닫히면 장치 연결도 자동으로 종료됩니다.
- Linux X11 멀티 X-Screen 환경에서 전용 X-Screen으로 출력할 때는 `'TimingSupport'`를 지정하지 않아도 고정밀 타이밍과 타임스탬프가 기본 활성화됩니다.
- `'LowPersistence'`, `'FastResponse'`, `'TimeWarp'`는 현재 `PsychOpenHMDVR` 드라이버에서는 효과가 없으며, Oculus Rift DK2의 경우 `1080x948@120 Hz` 단안 모드로 120 Hz 고속 표시가 가능합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOpenHMDVR](https://psychtoolbox.org/docs/PsychOpenHMDVR) · 확인: 2026-12-24 · 관련: [PsychOpenHMDVR](PsychVRToolbox/PsychOpenHMDVR.md), [PsychOpenHMDVR('SetupRenderingParameters')](PsychOpenHMDVR-SetupRenderingParameters.md), [PsychOpenHMDVR('Open')](PsychOpenHMDVR-Open.md), [PsychOpenHMDVR('Close')](PsychOpenHMDVR-Close.md)</sub>
