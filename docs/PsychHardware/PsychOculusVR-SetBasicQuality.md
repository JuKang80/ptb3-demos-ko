# PsychOculusVR('SetBasicQuality') — 기본 품질 설정

- 원문: https://psychtoolbox.org/docs/PsychOculusVR
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지의 해당 하위 명령 설명 전부, 단독 페이지 존재는 미확인)

`PsychOculusVR('SetBasicQuality', hmd, basicQuality);`

품질과 필요한 GPU 성능 사이의 기본 수준을 설정해요. 원문의 이 절 설명은 이 한 줄뿐이에요.

같은 문서의 `AutoSetupHMD` 절에서는 `basicQuality`를 품질과 연산량의 절충으로 설명해요. 0이면 최저 품질에 최저 성능 요구, 1이면 최대 품질에 최대 연산 부하이고, 0과 1 사이의 값으로 절충 정도를 바꿔요.

[역주] `SetBasicQuality`의 `basicQuality`에도 같은 0~1 범위가 그대로 적용되는지는 이 절에 적혀 있지 않아 미확인이에요.
