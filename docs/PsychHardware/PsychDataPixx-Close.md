# PsychDataPixx('Close') — 장치 연결 닫기

- 원문: https://psychtoolbox.org/docs/PsychDataPixx
- 확인 날짜: 2026-12-25
- 번역 범위: 메인 페이지 하위 명령 설명 (단독 페이지 미확인)

`PsychDataPixx('Close');`

장치 연결을 닫아요. 가상 연결 여러 개가 동시에 열려 있을 수 있어요. 이 함수 호출이 마지막 가상 연결을 닫으면 장치와의 실제 물리 연결이 닫히고 드라이버가 리셋돼요.

Datapixx 그래픽 모드를 쓰려고 PsychImaging을 사용했다면, 해당 온스크린 창이 닫힐 때 그 연결이 자동으로 닫혀요. 간단한 규칙으로는, 앞서 'Open' 함수를 호출한 경우에만 'Close' 함수를 호출하면 돼요.

스크립트의 마지막 명령으로 이 명령을 호출하세요. 'Close' 호출 뒤에는 이후의 모든 PsychDataPixx 명령이 무효가 돼요.
