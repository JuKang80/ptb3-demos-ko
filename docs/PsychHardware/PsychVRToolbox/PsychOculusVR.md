# PsychOculusVR — Oculus VR 하드웨어 상위 드라이버 (구 SDK)

- 원문: https://psychtoolbox.org/docs/PsychOculusVR
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (원문이 길어 주요 하위 명령 중심, 전체 목록은 미확인)

Oculus VR 하드웨어용 상위 드라이버예요. 벤더가 다른 VR 헤드셋까지 이식 가능한 코드를 쓰려면 이 드라이버 대신 PsychVRHMD를 쓰는 게 좋아요. PsychVRHMD가 Oculus Rift 등에 연결할 때 필요하면 이 드라이버를 쓰고, 이 드라이버는 Oculus 전용 기능을 몇 가지 노출하므로 PsychVRHMD 호출과 섞어 쓸 수 있어요. 설정법은 OculusVR 문서를 보라고 해요.

## 주요 사용법

- `oldverbosity = PsychOculusVR('Verbosity' [, newverbosity]);` — 드라이버 상태·경고·오류 메시지의 상세 수준을 조회·설정해요. 0=조용함, 1=오류만, 2=경고, 3=정보, 4=디버그예요.
- `hmd = PsychOculusVR('AutoSetupHMD' [, basicTask='Tracked3DVR'][, basicRequirements][, basicQuality=0][, deviceIndex]);` — Oculus HMD를 열어 좋은 기본 렌더링·표시 파라미터로 설정하고, PsychImaging 파이프라인 설정 줄을 생성해요. HMD에 표시하는 온스크린 창이 닫히면 장치 연결도 자동 종료돼요. 기본적으로 처음 감지된 HMD를 쓰고, 연결된 VR HMD가 없으면 기본 테스트·디버깅용 에뮬레이션 HMD를 열어요. `deviceIndex`로 특정 HMD를 고를 수 있어요.
- `basicTask` 기본값 'Tracked3DVR'은 헤드 모션 트래킹이 이끄는 입체 3D 렌더링, 'Stereoscopic'은 트래킹 없는 입체 자극, 'Monoscopic'은 HMD를 일반 모니터처럼 쓰는 단안 표시예요.
- `basicRequirements` 키워드: 'LowPersistence'(망막 노출 시간을 짧게; DK1에는 효과 없고 DK2 OLED 저잔상 스캔을 켬), 'ForceSize=widthxheight'(버퍼 크기 강제, 예 2200x1200), 'PerEyeFOV'(단안·입체 작업에서도 눈별 비대칭 시야각 사용), 'FastResponse'(최소 지연·빠른 픽셀 전환, DK1·DK2 OLED 오버드라이브), 'TimingSupport'(고정밀 타이밍; Linux X11 멀티 X-Screen의 전용 X-Screen으로 제시하면 항상 고정밀이고, 지정하면 DK2 추가 최적화가 켜짐), 'TimeWarp'(스캔아웃 시점 눈 자세 예측 타임워핑).
- `basicQuality`는 품질과 연산량의 절충으로 0이 최저 품질·최저 부하, 1이 최대 품질·최대 부하예요.
- `hmd = PsychOculusVR('Open' [, deviceIndex], …);` — 인덱스로 HMD를 열어요.
- `PsychOculusVR('SetAutoClose', hmd, mode);` — 자동 종료 모드예요. 0(기본)은 특별한 동작 없음, 1은 HMD에 표시하는 온스크린 창이 닫힐 때 해당 HMD를 닫고, 2는 열린 모든 HMD를 닫고 드라이버와 Oculus 런타임을 완전히 종료해요.
- `isOpen = PsychOculusVR('IsOpen', hmd);` — 열려 있으면 1, 아니면 0을 반환해요.
- `PsychOculusVR('Close' [, hmd])` — 지정한 HMD를 닫고, 핸들이 없으면 모든 HMD를 닫고 드라이버를 종료해요.
- `PsychOculusVR('Controllers', hmd);` — 연결된 컨트롤러 비트마스크를 반환해요. 클래식 Oculus 드라이버는 전용 컨트롤러를 지원하지 않아 항상 0을 반환해요.
- `info = PsychOculusVR('GetInfo', hmd);` — HMD 정보 구조체를 반환해요. 보장되는 필드는 handle, driver, type(예: 'Oculus'), modelName(예: 'Rift DK2'), separateEyePosesSupported예요. 마지막 필드는 DK1·DK2에서 항상 1이에요.
- `isSupported = PsychOculusVRCore('Supported');` — 드라이버가 동작하면 1, 아니면 0이에요.
- `PsychOculusVRCore('VRAreaBoundary', …)` — 이 클래식 드라이버는 VR 영역 경계를 지원하지 않아 호환용 무동작 결과를 반환해요(isVisible 항상 0, 경계는 빈 행렬).
- `input = PsychOculusVRCore('GetInputState', hmd, controllerType);` — 전용 VR 컨트롤러를 지원하지 않아 키보드 에뮬레이션 기반의 최소 입력 상태만 반환해요. Valid, Time, Buttons 필드만 있고 Buttons는 KbCheck의 keyCode 벡터와 비슷해요.
- `pulseEndTime = PsychOculusVR('HapticPulse', hmd, controllerType [, duration=2.5][, freq=1.0][, amplitude=1.0]);` — 햅틱 피드백을 지원하지 않아 아무것도 하지 않고 그럴듯한 pulseEndTime만 반환해요.
- `state = PsychOculusVRCore('PrepareRender', hmd [, userTransformMatrix][, reqmask=1][, targetTime]);` — 새 3D 입체 프레임 렌더링 사이클 시작을 표시하고 헤드 트래킹 기반 정보를 담은 구조체를 반환해요. state.tracked 비트는 +1이면 머리 방향, +2이면 절대 위치가 트래킹됨을 뜻해요.

[역주] 원문에 "automaticaly", "recommmended" 오타가 있어요. 또 'ForceSize' 설명에서 pixelsPerDisplay 파라미터 위치를 PsychOpenXR('SetupRenderingParameters')로 적어 둔 부분은 이 문서 맥락상 복사 오류로 보여요.
