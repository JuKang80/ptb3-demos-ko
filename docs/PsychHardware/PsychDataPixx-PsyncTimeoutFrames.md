# PsychDataPixx('PsyncTimeoutFrames') — PSYNC 코드 인식 타임아웃 조회·설정

- 원문: https://psychtoolbox.org/docs/PsychDataPixx
- 확인 날짜: 2026-12-25
- 번역 범위: 메인 페이지 하위 명령 설명 (단독 페이지 미확인)

`oldtimeout = PsychDataPixx('PsyncTimeoutFrames' [, timeoutFrames]);`

장치가 PSYNC 코드를 인식하는 타임아웃을 비디오 주사율(refresh rate) 주기 단위로 조회하거나 설정해요. 기본값은 5분 상당으로 설정돼 있어요. 즉 장치가 비디오 스트림에서 PSYNC 마커 토큰을 기다리라는 지시를 받았는데 5분 안에 기대한 토큰을 받지 못하면, 토큰을 받은 것처럼 처리를 계속해요. 프로그래밍 오류나 다른 오작동으로 장치가 멈추는 것을 막으려고 써요. 기본 설정인 5분은 매우 넉넉해요. 이 함수로 기본값을 덮어써서 1~65535 비디오 주사율 주기 사이의 임의의 타임아웃을 설정할 수 있어요.
