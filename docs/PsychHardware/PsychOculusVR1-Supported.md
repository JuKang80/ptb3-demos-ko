# PsychOculusVR1('Supported') — 드라이버 동작 여부 조회

- 원문: https://psychtoolbox.org/docs/PsychOculusVR1
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지의 해당 하위 명령 설명 전부, 단독 페이지 존재는 미확인)

`isSupported = PsychOculusVR1('Supported');`

Oculus 드라이버가 동작하면 1을, 그렇지 않으면 0을 반환해요. VR 런타임 라이브러리가 성공적으로 초기화되고 VR 서버 프로세스에 연결됐으면 드라이버가 동작하는 상태예요. 서버 프로세스가 실행 중이 아니거나 필요한 런타임 라이브러리가 올바르게 설치되지 않았으면 0을 반환해요.
