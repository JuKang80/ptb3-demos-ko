# PsychOpenHMDVR — OpenHMD 지원 VR 하드웨어 상위 드라이버

Linux/X11 환경에서 오픈소스 OpenHMD 라이브러리(`libopenhmd.so` v0.3+)를 통해 VR HMD를 제어하는 베타(BETA) 품질의 상위 드라이버입니다.

## 자주 쓰는 예시

```matlab
PsychImaging('PrepareConfiguration');
hmd = PsychOpenHMDVR('AutoSetupHMD', 'Tracked3DVR', '', 0);
[window, windowRect] = PsychImaging('OpenWindow', screenNumber);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `subcommand` | `'AutoSetupHMD'`, `'Open'`, `'Close'`, `'SetAutoClose'`, `'IsOpen'`, `'GetInfo'`, `'Verbosity'` 등 | 필수 |
| `basicTask` | `'AutoSetupHMD'` 작업 모드(`'Tracked3DVR'`, `'Stereoscopic'`, `'Monoscopic'`) | `'Tracked3DVR'` |
| `basicRequirements` | `'ForceSize=WxH'`, `'PerEyeFOV'` 등 요구 키워드(`LowPersistence`/`FastResponse`/`TimeWarp`는 무동작) | `''` |
| `basicQuality` | 품질과 연산량 균형(`0`~`1`) | `0` |

## 주의할 점

- 네이티브 XOrg X-Server를 사용하는 Linux/X11 전용이며, `libopenhmd.so`(v0.3+, Ubuntu 20.04+/Debian 11+ `libopenhmd0`)와 `libhidapi-libusb.so` 설치가 필요합니다.
- Linux 4.16 이후 커널에서는 HMD를 전용 X-Screen(보통 X-Screen 1)에 단독 할당하는 멀티 X-Screen `xorg.conf`(`Option "Enable" "on"`) 구성이 필수입니다.
- 전용 VR 컨트롤러와 플레이 영역 경계는 지원하지 않으며, 연결된 HMD가 없으면 에뮬레이션 HMD를 엽니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychOpenHMDVR](https://psychtoolbox.org/docs/PsychOpenHMDVR) · 확인: 2026-12-23 · 관련: [PsychVRToolbox](../PsychVRToolbox.md), [PsychVRHMD](PsychVRHMD.md), [PsychOpenXR](PsychOpenXR.md), [OculusVR](OculusVR.md)</sub>
