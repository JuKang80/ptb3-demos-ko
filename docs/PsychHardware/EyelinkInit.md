# EyelinkInit — Eyelink 시스템·연결 초기화

- 원문: https://psychtoolbox.org/docs/EyelinkInit
- 확인 날짜: 2026-12-25
- 번역 범위: 전문 (짧은 문서라 전체를 설명으로 재구성)

`[result dummy] = EyelinkInit([dummy=0][enableCallbacks=1])`

Eyelink 시스템과 연결을 초기화해요.

- `dummy`: 생략하거나 0이면 실제 초기화를 시도하고, 1이면 더미 모드용 `initializedummy` 사용을 강제해요. 일반 초기화가 실패하면 더미 초기화 선택지를 제공해요.
- `enableCallbacks`: 0이면 콜백 없이, 피험자 PC에 눈 카메라 영상을 표시하지 않고 동작해요. 생략하거나 1이면 기본 콜백 디스패처 `PsychEyelinkDispatchCallback.m`으로 트래커 셋업·드리프트 보정 중 콜백과 영상 표시를 해요. 표준이 아닌 디스패처를 쓰려면 자기 디스패처 함수의 이름 문자열을 넘겨요.

반환값 `result`는 성공하면 1, 아니면 0이고, `dummy`는 더미 모드로 초기화됐으면 1, 아니면 0이에요.

파일 위치는 `Psychtoolbox/PsychHardware/EyelinkToolbox/EyelinkOneLiners/EyelinkInit.m`예요.

[역주] 원문에 `initilization`(initialization), `succesful`(successful) 오타가 있어요.
