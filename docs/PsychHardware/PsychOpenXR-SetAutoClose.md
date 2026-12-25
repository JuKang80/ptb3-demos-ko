# PsychOpenXR('SetAutoClose') — 자동 종료 모드 설정

- 원문: https://psychtoolbox.org/docs/PsychOpenXR
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지의 해당 하위 명령 설명 전부, 단독 페이지 존재는 미확인)

`PsychOpenXR('SetAutoClose', hmd, mode);`

핸들 `hmd`인 장치의 자동 종료 모드를 설정해요. `mode` 0(기본값)은 특별한 일을 하지 않아요. 1은 장치에 표시하는 온스크린 창이 닫힐 때 장치 `hmd`를 닫아요. 2는 1과 같되 열린 HMD를 모두 닫고 드라이버와 OpenXR 런타임 전체를 종료하는 완전한 정리를 해요.
