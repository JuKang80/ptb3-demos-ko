# PsychOculusVR1 — Oculus VR 하드웨어 상위 드라이버 (v1.16+ 런타임)

- 원문: https://psychtoolbox.org/docs/PsychOculusVR1
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (원문이 길어 주요 하위 명령 중심, 전체 목록은 미확인)

버전 1.16 이후 런타임을 쓰는 Oculus VR 하드웨어용 상위 드라이버예요. 벤더가 다른 헤드셋까지 이식 가능한 코드는 PsychVRHMD를 쓰는 게 좋고, 이 드라이버의 Oculus 전용 기능은 PsychVRHMD 호출과 섞어 쓸 수 있어요. 설정법은 OculusVR 문서를 보라고 해요.

## 주요 사용법

- `oldverbosity = PsychOculusVR1('Verbosity' [, newverbosity]);` — 메시지 상세 수준 조회·설정이에요. 0=조용함, 1=오류만, 2=경고, 3=정보, 4=디버그예요.
- `hmd = PsychOculusVR1('AutoSetupHMD' [, basicTask='Tracked3DVR'][, basicRequirements][, basicQuality=0][, deviceIndex]);` — Oculus HMD를 열어 기본 렌더링·표시 파라미터로 설정하고 PsychImaging 파이프라인 설정 줄을 생성해요. 온스크린 창이 닫히면 연결도 자동 종료돼요. 기본적으로 처음 감지된 HMD를 쓰고, 연결된 HMD가 없으면 빈 [] 핸들을 반환해요. 기계당 HMD 하나만 지원돼요.
- `basicTask` 기본값 'Tracked3DVR'은 헤드 트래킹 입체 3D, 'Stereoscopic'은 트래킹 없는 입체, 'Monoscopic'은 일반 모니터 같은 단안 표시예요. 단안·입체 모드에서는 양쪽 눈에 동일한 시야각을 제시하고, 'Tracked3DVR'에서는 눈마다 다른 시야각을 써요.
- `basicRequirements` 키워드: 'DebugDisplay'(HMD 출력을 온스크린 창에도 표시, 디버깅용), 'Float16Display'(16 bpc float 렌더링·합성·표시 요청, 생략 시 sRGB 약 감마 2.2 8 bpc), 'ForceSize=widthxheight'(버퍼 크기 강제), 'PerEyeFOV'(눈별 비대칭 시야각), 'TimingSupport'(이 드라이버는 제시 타이밍을 신뢰할 수 없다고 원문이 명시해 쓸모없다고 해요).
- `basicQuality`는 0(최저 품질·최저 부하)부터 1(최대 품질·최대 부하) 사이 절충이에요.
- `hmd = PsychOculusVR1('Open' [, deviceIndex], …);` — 인덱스로 HMD를 열어요.
- `PsychOculusVR1('SetAutoClose', hmd, mode);` — 0(기본) 무동작, 1은 온스크린 창 종료 시 해당 HMD 종료, 2는 모든 HMD 종료와 드라이버·런타임 완전 종료예요.
- `isOpen = PsychOculusVR1('IsOpen', hmd);` / `PsychOculusVR1('Close' [, hmd]);` — 열림 여부 조회와 종료예요. 핸들이 없으면 전부 닫고 드라이버를 종료해요.
- `PsychOculusVR1('Controllers', hmd);` — 연결된 컨트롤러 비트마스크예요. HMD를 연 뒤의 핫플러그는 감지하지 못해요.
- `info = PsychOculusVR1('GetInfo', hmd);` — handle, driver, type, modelName, separateEyePosesSupported 필드가 보장되는 정보 구조체예요.
- `isSupported = PsychOculusVR1('Supported');` — 드라이버 동작 여부예요.
- `[isVisible, playAreaBounds, OuterAreaBounds] = PsychOculusVR1('VRAreaBoundary', hmd [, requestVisible]);` — VR 플레이 영역 경계 표시를 요청하고 현재 범위를 반환해요. 경계는 3-by-n 행렬로 각 열이 [x;y;z] 정의점이고, 빈 반환값은 영역 미정의를 뜻해요.
- `TestVRBoundary` / `TestVRBoundaryPoint` — 트래킹 장치나 3D 점이 VR 경계와 충돌하는지 반환해요. boundaryType 0은 플레이 영역, 1은 바깥 경계예요.
- `input = PsychOculusVR1('GetInputState', hmd, controllerType);` — 컨트롤러 입력 상태 구조체예요. ActiveInputs 비트마스크는 +1 Buttons, +2 Touches, +4 Trigger, +8 Grip처럼 실제 물리 입력이 있는 범주를 표시해요.

[역주] 원문에 "recommmended", "unprecise" 표기가 있어요. 또 'ForceSize' 설명의 pixelsPerDisplay 위치를 PsychOpenXR('SetupRenderingParameters')로 적은 부분은 복사 오류로 보여요.
