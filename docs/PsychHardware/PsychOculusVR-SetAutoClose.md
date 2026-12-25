# PsychOculusVR('SetAutoClose') — HMD 자동 종료 모드 설정

- 원문: https://psychtoolbox.org/docs/PsychOculusVR
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지의 해당 하위 명령 설명 전부, 단독 페이지 존재는 미확인)

`PsychOculusVR('SetAutoClose', hmd, mode);`

핸들 `hmd`인 HMD의 자동 종료 모드를 설정해요.

- `mode` 0(기본값): 특별한 동작을 하지 않아요.
- `mode` 1: HMD에 표시하는 온스크린 창이 닫힐 때 HMD `hmd`를 닫아요.
- `mode` 2: 1과 같지만 열린 모든 HMD를 닫고 드라이버와 Oculus 런타임 전체를 종료해요. 완전한 정리예요.
