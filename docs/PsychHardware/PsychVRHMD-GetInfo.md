# PsychVRHMD('GetInfo') — HMD 정보 구조체 반환

- 원문: https://psychtoolbox.org/docs/PsychVRHMD
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지의 해당 하위 명령 설명 전부, 단독 페이지 존재는 미확인)

`info = PsychVRHMD('GetInfo', hmd);`

HMD `hmd`에 대한 정보를 담은 구조체 `info`를 가져와요. 반환 구조체에는 최소한 다음 표준 필드가 들어 있어요.

- `handle`: 해당 HMD의 드라이버 내부 핸들
- `driver`: 실제 드라이버의 함수 핸들(예: @PsychOculusVR)
- `type`: 장치의 종류·제조사(예: 'Oculus')
- `subtype`: 더 구체적인 드라이버 종류(예: 'Oculus-classic', 'Oculus-1')
- `modelName`: 모델 이름 문자열(예: 'Rift DK2')
- `separateEyePosesSupported`: PsychVRHMD('GetEyePose') 사용이 VR 경험 품질을 높이면 1, 개선이 기대되지 않아 처리 시간을 아끼려고 생략해도 되면 0이에요. 모든 최신 런타임에서는 0(혜택 없음)이에요.
- `VRControllersSupported`: PsychVRHMD('GetInputState')가 실제 전용 VR 컨트롤러 입력을 제공하면 1이에요. 일반 키보드를 버튼 컨트롤러처럼 쓰는 등 제한적으로 에뮬레이션만 되면 0이에요.
- `handTrackingSupported`: PsychVRHMD('PrepareRender')에 reqmask +2를 주면 유효한 트래킹 손 컨트롤러 정보를 제공하면 1, 지원되지 않아 가짜 값만 보고하면 0이에요. 드라이버가 1을 보고해도 트래킹 하드웨어가 없거나 분리되면 런타임에 의미 있는 정보를 주지 못할 수 있어요. 이 플래그는 코드의 성능 최적화를 돕는 용도예요.
- `hapticFeedbackSupported`: 일부 컨트롤러에서 기본 햅틱 피드백이 원리상 지원되면 1, 아니면 0이에요. 1이어도 적합한 하드웨어가 구성·존재하지 않으면 실제 피드백이 없을 수 있어요. 1보다 큰 플래그는 더 고급 햅틱 피드백을 뜻할 수 있으므로, PsychVRHMD('HapticPulse')가 원리상 동작하는지 알려면 값이 1인지 검사해야 해요.
- `eyeTrackingSupported`: 시선 트래킹 역량 정보예요. 0은 미지원, +1은 시선 벡터 하나 이상 보고, +2는 양안 눈별 트래킹 데이터 보고 지원, +1024는 HTC 독점 SRAnipal 시선 트래킹으로 더 상세한 시선 데이터 보고가 가능함을 뜻해요.
- `articulatedHandTrackingSupported`: 손 트래킹 역량 정보예요. +1은 보통 양손 모두 기본 관절형 손 트래킹 지원, 0은 미지원이에요. 방식은 카메라·컴퓨터 비전, 마커 기반 트래킹, 센서 장갑 등 OpenXR 런타임이 지원하는 방식에 따라 달라요.

정보 구조체에는 제조사별 정보가 훨씬 더 들어 있을 수 있지만, 위 항목은 모든 장치에서 지원돼요.

[역주] 원문 다른 절에서는 `info = PsychVRHMD('GetInfo');`처럼 `hmd` 없이 적힌 곳도 있어요. 인자 생략 가능 여부는 미확인이에요.
