# PsychOculusVR1('GetInfo') — HMD 정보 조회

- 원문: https://psychtoolbox.org/docs/PsychOculusVR1
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지의 해당 하위 명령 설명 전부, 단독 페이지 존재는 미확인)

`info = PsychOculusVR1('GetInfo', hmd);`

HMD `hmd`에 대한 정보를 담은 구조체 `info`를 가져와요. 반환 구조체에는 최소한 다음 표준 필드가 들어 있어요.

- `handle` — 해당 HMD의 드라이버 내부 핸들이에요.
- `driver` — HMD의 실제 드라이버 함수 핸들로, 예를 들어 @PsychOculusVR1이에요.
- `type` — 장치의 종류·벤더를 나타내며, 예를 들어 'Oculus'예요.
- `modelName` — 장치 모델 이름 문자열로, 예를 들어 'Rift DK2'예요.
- `separateEyePosesSupported` — PsychOculusVR1('GetEyePose') 사용이 VR 경험 품질을 높이면 1, 향상을 기대할 수 없어 품질 손실 없이 처리 시간을 아끼려고 'GetEyePose'를 피할 수 있으면 0이에요. 빠른 머리 움직임에서 그 함수가 VR 경험 품질을 높일 수 있어, 최소한 Rift DK1과 DK2에서는 항상 1을 반환해요.

반환 구조체에 정보가 더 있을 수 있지만, 위에 적은 필드만 장기적으로 보장돼요. 다른 필드는 예고 없이 사라지거나 형식과 의미가 바뀔 수 있어요. 사용 가능한 필드의 자세한 정보는 'help PsychVRHMD'를 보라고 해요.
