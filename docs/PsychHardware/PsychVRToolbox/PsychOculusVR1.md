# PsychOculusVR1 — Oculus VR 하드웨어 상위 드라이버 (v1.16+ 런타임)

Windows용 Oculus SDK·런타임 v1.16 이상을 사용하는 Oculus Rift CV1 이후 HMD와 Oculus Touch 컨트롤러를 제어하는 상위 드라이버입니다.

## 자주 쓰는 예시

```matlab
PsychImaging('PrepareConfiguration');
hmd = PsychOculusVR1('AutoSetupHMD', 'Tracked3DVR', 'DebugDisplay', 0);
[window, windowRect] = PsychImaging('OpenWindow', screenNumber);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `subcommand` | `'AutoSetupHMD'`, `'Open'`, `'Close'`, `'GetInfo'`, `'Supported'`, `'Controllers'`, `'GetInputState'`, `'VRAreaBoundary'`, `'TestVRBoundary'`, `'Verbosity'` 등 | 필수 |
| `basicTask` | `'AutoSetupHMD'` 작업 모드(`'Tracked3DVR'`, `'Stereoscopic'`, `'Monoscopic'`) | `'Tracked3DVR'` |
| `basicRequirements` | `'DebugDisplay'`, `'Float16Display'`, `'ForceSize=WxH'`, `'PerEyeFOV'` 등 요구 키워드 | `''` |
| `basicQuality` | 품질과 연산량 균형(`0`=최저 부하 ~ `1`=최고 품질) | `0` |

## 주의할 점

- 컴퓨터당 HMD 1대만 지원하며 연결된 HMD가 없으면 빈 핸들 `[]`을 반환합니다.
- Windows Oculus v1 런타임 구조상 정밀한 시각 제시 타이밍과 타임스탬프는 신뢰하기 어렵기 때문에 `'TimingSupport'` 키워드는 실질적인 효과가 없습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOculusVR1](https://psychtoolbox.org/docs/PsychOculusVR1) · 확인: 2026-12-23 · 관련: [PsychVRToolbox](../PsychVRToolbox.md), [OculusVR](OculusVR.md), [PsychVRHMD](PsychVRHMD.md), [PsychOculusVR](PsychOculusVR.md)</sub>
