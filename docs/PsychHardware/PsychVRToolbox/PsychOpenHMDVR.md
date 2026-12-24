# PsychOpenHMDVR — OpenHMD 지원 VR 하드웨어 상위 드라이버

- 원문: https://psychtoolbox.org/docs/PsychOpenHMDVR
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (원문이 길어 설정과 주요 하위 명령 중심, 전체 목록은 미확인)

OpenHMD를 통해 지원하는 VR 하드웨어용 상위 드라이버예요. 현재는 네이티브 XOrg X-Server를 쓰는 Linux/X11 전용이에요. 이식 가능한 코드는 PsychVRHMD를 쓰는 게 좋고, OpenHMD 전용 기능은 섞어 쓸 수 있어요.

## 설정

libopenhmd.so 버전 0.3 이후가 링커가 접근할 수 있는 경로(예: /usr/local/lib/)에 설치돼 있어야 해요. 직접 빌드하거나 사전 컴파일된 라이브러리를 받을 수 있고, libhidapi-libusb.so도 필요해요. Ubuntu 20.04-LTS 이후나 Debian 11 이후에서는 `sudo apt install libopenhmd0`으로 버전 0.3을 받을 수 있어요.

Linux 4.16 이후에서는 일부 HMD(예: Oculus Rift 모델)가 멀티 X-Screen 설정에서만 동작해요. HMD 비디오 출력을 전용 X-Screen(보통 X-Screen 1)에 단독으로 할당해야 하고, 단일 X-Screen 동작은 실전에서 쓸 수 없다고 해요. xorg.conf는 수동으로 만들어야 하며 HMD 출력의 "Monitor" 절에 `Option "Enable" "on"` 줄이 필요해요.

이 드라이버는 현재 BETA 품질로 간주되며 예고 없이 하위 호환이 깨지는 변경이 있을 수 있다고 해요.

## 주요 사용법

- `oldverbosity = PsychOpenHMDVR('Verbosity' [, newverbosity]);` — 0=조용함, 1=오류만, 2=경고, 3=정보, 4=디버그예요.
- `hmd = PsychOpenHMDVR('AutoSetupHMD' [, basicTask='Tracked3DVR'][, basicRequirements][, basicQuality=0][, deviceIndex]);` — OpenHMD 지원 HMD를 열어 기본 파라미터로 설정하고 PsychImaging 설정 줄을 생성해요. 온스크린 창이 닫히면 연결도 자동 종료돼요. 연결된 HMD가 없으면 에뮬레이션 HMD를 열어요.
- `basicTask`는 'Tracked3DVR'(기본), 'Stereoscopic', 'Monoscopic'이에요. Rift DK2는 비디오 모드를 1080x948@120 Hz로 설정하면 양쪽 눈에 동일한 단안 이미지를 주사율(refresh rate) 120 Hz로 표시해 고속 모니터처럼 쓸 수 있다고 해요.
- `basicRequirements` 키워드: 'LowPersistence'(현재 이 드라이버에서는 효과 없음), 'ForceSize=widthxheight', 'PerEyeFOV', 'FastResponse'(현재 아무것도 하지 않음), 'TimingSupport'(전용 X-Screen 제시 시 항상 고정밀이라 사실상 불필요), 'TimeWarp'(현재 아무것도 하지 않음).
- `basicQuality`는 0부터 1 사이 품질·부하 절충이에요.
- `Open`, `SetAutoClose`(0/1/2), `IsOpen`, `Close`, `Controllers`는 다른 VR 드라이버와 같은 의미예요.
- `info = PsychOpenHMDVR('GetInfo', hmd);` — type은 예컨대 'OpenHMD', modelName은 예컨대 'Rift (DK2)'이고, separateEyePosesSupported는 이 드라이버에서 항상 0을 반환해요.
- `isSupported = PsychOpenHMDVRCore('Supported');` — 드라이버 동작 여부예요.
- `PsychOpenHMDVRCore('VRAreaBoundary', …)` — VR 영역 경계를 지원하지 않아 호환용 무동작 결과를 반환해요.
- `input = PsychOpenHMDVRCore('GetInputState', hmd, controllerType);` — 전용 VR 컨트롤러를 지원하지 않아 키보드 에뮬레이션 기반 최소 입력 상태만 반환해요.

[역주] 원문에 "recommmended" 오타가 있고, 'ForceSize' 설명의 pixelsPerDisplay 위치를 PsychOpenXR('SetupRenderingParameters')로 적은 부분은 복사 오류로 보여요.
