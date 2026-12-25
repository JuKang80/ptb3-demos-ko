# PsychOculusVR1('GetEyeShiftVector') — 눈 위치 이동 벡터 조회

- 원문: https://psychtoolbox.org/docs/PsychOculusVR1
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지의 해당 하위 명령 설명 전부, 단독 페이지 존재는 미확인)

`[headToEyeShiftv, headToEyeShiftMatrix] = PsychOculusVR1('GetEyeShiftVector', hmd, eye);`

HMD `hmd`의 눈 `eye`가 로컬 머리·HMD 기준 프레임 원점에 대해 어디에 있는지를 정하는 3D 이동 벡터 `[tx, ty, tz]`를 가져와요. 전역 머리 포즈를 눈 포즈로 바꿀 때 필요하고, 예를 들어 `PsychOculusVR1('GetEyePose')` 출력을 실제 트래킹·예측 눈 위치로 바꿔 입체 렌더링에 써요.

`headToEyeShiftv` 벡터와 함께 대응하는 4x4 이동 행렬 `headToEyeShiftMatrix`도 편의상 반환해요.

[역주] 원문은 "into a eye pose"로 a/an 표기가 어긋나요.
