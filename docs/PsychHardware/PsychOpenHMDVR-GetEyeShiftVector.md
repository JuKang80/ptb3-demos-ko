# PsychOpenHMDVR('GetEyeShiftVector') — 눈 위치 이동 벡터 조회

- 원문: https://psychtoolbox.org/docs/PsychOpenHMDVR
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지의 해당 하위 명령 설명 전부, 단독 페이지 존재는 미확인)

`[headToEyeShiftv, headToEyeShiftMatrix] = PsychOpenHMDVR('GetEyeShiftVector', hmd, eye);`

HMD `hmd`의 눈 `eye` 위치를, 머리·HMD 기준 프레임 원점에 대한 3D 이동 벡터 [tx, ty, tz]로 반환해요. 전역 머리 자세를 눈 자세로 바꿀 때, 예를 들어 `PsychOpenHMDVR('GetEyePose')` 출력을 입체 렌더링용 실제 추적·예측 눈 위치로 바꿀 때 필요해요. 벡터 `headToEyeShiftv`에 더해 대응하는 4x4 이동 행렬 `headToEyeShiftMatrix`도 편의를 위해 함께 반환해요.

[역주] 원문은 "into a eye pose"로 a/an 표기가 어긋나요.
