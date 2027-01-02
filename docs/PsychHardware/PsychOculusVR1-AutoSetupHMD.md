# PsychOculusVR1('AutoSetupHMD') — Oculus SDK 1.x HMD 자동 설정

Oculus SDK 1.x(Rift CV1 등) HMD를 열어 권장 렌더링·표시 파라미터를 구성하고, `PsychImaging('AddTask', ...)` 파이프라인 설정을 자동으로 추가합니다.

## 자주 쓰는 예시

```matlab
PsychImaging('PrepareConfiguration');
hmd = PsychOculusVR1('AutoSetupHMD', 'Tracked3DVR', 'Float16Display', 1);
[window, windowRect] = PsychImaging('OpenWindow', screenid);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `basicTask` | 작업 모드 (`'Tracked3DVR'`=헤드 트래킹 3D, `'Stereoscopic'`=트래킹 없는 입체, `'Monoscopic'`=단안 표시) | `'Tracked3DVR'` |
| `basicRequirements` | 공백 구분 요구사항 (`'DebugDisplay'`, `'Float16Display'`, `'ForceSize=WxH'`, `'PerEyeFOV'`, `'TimingSupport'`) | 없음 |
| `basicQuality` | 품질·연산량 절충 수준 (`0`=최저 품질·최소 부하 ~ `1`=최고 품질·최대 부하) | `0` |
| `deviceIndex` | 열려는 HMD 인덱스(현재 호스트당 1대 지원) | 첫 감지 장치 |
| `hmd` *(반환)* | 초기화된 HMD 핸들(연결된 HMD가 없으면 `[]`) | — |

## 주의할 점

- HMD용 온스크린 창이 닫히면 장치 연결도 자동 종료됩니다.
- `'DebugDisplay'`는 데스크톱 창에 HMD 출력을 미러링하지만 성능·지연·타이밍에 악영향을 주므로 디버깅 전용으로만 사용합니다.
- 이 드라이버는 VR 컴포지터를 거치므로 `'TimingSupport'`를 지정해도 고정밀 제시 타이밍은 보장되지 않으며, `'Float16Display'` 생략 시 Rift CV1에 맞춘 8 bpc sRGB 형식을 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOculusVR1](https://psychtoolbox.org/docs/PsychOculusVR1) · 확인: 2026-12-24 · 관련: [PsychOculusVR1](PsychVRToolbox/PsychOculusVR1.md), [PsychOculusVR1('SetupRenderingParameters')](PsychOculusVR1-SetupRenderingParameters.md), [PsychOculusVR1('Open')](PsychOculusVR1-Open.md), [PsychOculusVR1('Close')](PsychOculusVR1-Close.md)</sub>
