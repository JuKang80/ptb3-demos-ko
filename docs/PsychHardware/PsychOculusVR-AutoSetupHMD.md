# PsychOculusVR('AutoSetupHMD') — Oculus HMD 자동 설정

Oculus HMD(Rift DK1·DK2)를 열어 권장 렌더링·표시 파라미터를 설정하고, `PsychImaging('AddTask', ...)` 파이프라인 구성을 자동으로 추가합니다.

## 자주 쓰는 예시

```matlab
PsychImaging('PrepareConfiguration');
hmd = PsychOculusVR('AutoSetupHMD', 'Tracked3DVR', 'LowPersistence FastResponse TimeWarp', 1);
[window, windowRect] = PsychImaging('OpenWindow', screenid);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `basicTask` | 작업 모드 (`'Tracked3DVR'`=헤드 트래킹 3D, `'Stereoscopic'`=트래킹 없는 입체, `'Monoscopic'`=단안 표시) | `'Tracked3DVR'` |
| `basicRequirements` | 공백 구분 요구사항 문자열 (`'LowPersistence'`, `'ForceSize=WxH'`, `'PerEyeFOV'`, `'FastResponse'`, `'TimingSupport'`, `'TimeWarp'`) | 없음 |
| `basicQuality` | 품질·연산량 절충 수준 (`0`=최저 품질·최소 부하 ~ `1`=최고 품질·최대 부하) | `0` |
| `deviceIndex` | 열려는 HMD 장치 인덱스 | 첫 감지 장치(없으면 시뮬레이션 HMD) |
| `hmd` *(반환)* | 초기화된 Oculus HMD 핸들 | — |

## 주의할 점

- HMD용 온스크린 창이 닫히면 장치 연결도 자동으로 정리됩니다.
- `'LowPersistence'`는 Rift DK2 OLED 패널에서 저잔상 스캔을 켜며 DK1에는 효과가 없고, `'FastResponse'`는 OLED 패널 오버드라이브 후처리를 활성화해 GPU 부하가 증가합니다.
- `'PerEyeFOV'`를 지정하면 `'Monoscopic'`·`'Stereoscopic'` 모드에서도 눈별 비대칭 시야각을 사용하므로 사용자 코드에서 눈별 투영 행렬을 적용해야 합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOculusVR](https://psychtoolbox.org/docs/PsychOculusVR) · 확인: 2026-12-24 · 관련: [PsychOculusVR](PsychVRToolbox/PsychOculusVR.md), [PsychOculusVR('SetupRenderingParameters')](PsychOculusVR-SetupRenderingParameters.md), [PsychOculusVR('Open')](PsychOculusVR-Open.md), [PsychOculusVR('Close')](PsychOculusVR-Close.md)</sub>
