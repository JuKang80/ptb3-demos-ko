# PsychOpenXR('GetInfo') — 장치 정보 조회

- 원문: https://psychtoolbox.org/docs/PsychOpenXR
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지의 해당 하위 명령 설명 전부, 단독 페이지 존재는 미확인)

`info = PsychOpenXR('GetInfo', hmd);`

장치 `hmd`에 대한 정보가 담긴 구조체 `info`를 가져와요. 반환되는 정보 구조체에는 최소한 다음 표준 필드가 들어 있어요.

- `handle` = 해당 장치의 드라이버 내부 핸들이에요.
- `driver` = 장치의 실제 드라이버 함수 핸들로, 예를 들어 @PsychOpenXR예요.
- `type` = 장치의 종류·제조사를 정의하며, 예를 들어 'OpenXR'예요.
- `modelName` = 장치 모델 이름 문자열로, 예를 들어 'Rift DK2'예요.
- `separateEyePosesSupported` = PsychOpenXR('GetEyePose')를 쓰면 VR 경험 품질이 좋아지면 1, 개선이 기대되지 않아 처리 시간을 아끼려고 'GetEyePose'를 피할 수 있으면 0이에요. 이 PsychOpenXR 드라이버에서는 항상 0을 반환해요.
- `VRControllersSupported` = PsychVRHMD('GetInputState')가 실제 전용 VR 컨트롤러 입력을 제공하면 1이에요. 일반 키보드를 버튼 컨트롤러로 전용해 키보드 키를 OVR.Button_XXX 버튼에 매핑하는 식으로 컨트롤러가 제한적으로만 에뮬레이션되면 0이에요.
- `handTrackingSupported` = reqmask +2로 PsychVRHMD('PrepareRender')를 호출하면 유효한 추적 핸드 컨트롤러 정보를 제공하면 1, 지원되지 않아 가짜 값만 보고하면 0이에요. 드라이버가 여기서 1을 보고해도, 필요한 추적 하드웨어가 없거나 연결이 끊긴 경우처럼 런타임에 의미 있는 정보를 제공하지 못할 수 있어요. 이 플래그는 코드의 추가 성능 최적화를 돕기 위한 것이에요.
- `hapticFeedbackSupported` = 일부 컨트롤러에서 기본 햅틱 피드백이 원칙적으로 지원되면 1, 아니면 0이에요. 0이면 햅틱 피드백 지원이 없다는 뜻이지만, 1이어도 적합한 하드웨어가 구성·존재하지 않으면 실제 피드백이 없을 수 있어요. 1보다 큰 플래그는 더 고급 햅틱 피드백이 있음을 나타낼 수 있으므로, 기본 피드백 능력으로 간주되는 PsychVRHMD('HapticPulse')가 원칙적으로 동작하는지 알려면 설정이 == 1인지 검사해야 해요.
- `eyeTrackingSupported` = 시선 추적 능력에 대한 정보예요. +1이면 최소 하나의 시선 벡터가 보고돼요. +2이면 양안 눈별 추적 데이터 보고가 지원돼요. +1024이면 더 자세한 시선 데이터 보고를 위한 HTC 독점 SRAnipal 시선 추적을 쓸 수 있어요.
- `articulatedHandTrackingSupported` = 손 추적 능력에 대한 정보예요. +1이면 기본 관절 손 추적이 지원되며, 보통 양손 모두예요. 0이면 관절 손 추적 지원이 없어요. 손 추적 방식은 카메라와 컴퓨터 비전 기반 마커리스 광학 추적일 수도 있고, 마커 기반 추적일 수도 있으며, 예를 들어 센서 장갑 입력 장치나 OpenXR 런타임이 지원하는 다른 적합한 미래 방식일 수도 있어요.

반환되는 구조체에는 정보가 더 들어 있을 수 있지만, 위에 언급한 필드만 장기적으로 제공이 보장돼요. 다른 필드는 언제든 사라지거나 형식·의미가 바뀔 수 있어요. 사용 가능한 필드에 대한 자세한 정보는 'help PsychVRHMD'를 보세요.

[역주] 원문은 "still don't provide"로 주어와 동사가 어긋나고, "more extensive" 앞에 "for more extensive gaze data"로 적혀 있어요.
