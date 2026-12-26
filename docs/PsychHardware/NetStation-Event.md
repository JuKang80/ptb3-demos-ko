# NetStation('Event') — 호스트에 이벤트 전송

- 원문: https://psychtoolbox.org/docs/NetStation
- 확인 날짜: 2026-12-25
- 번역 범위: 메인 페이지 하위 명령 설명 (단독 페이지 미확인)

`NetStation('Event' [,code] [,starttime] [,duration] [,keycode1] [,keyvalue1] [...])`

NetStation 호스트에 이벤트를 보내요. 'Event' 버전은 수신 확인(acknowledgement)을 기다려요. 시간이 중요한 요소라면 이벤트 명령을 세션 후반(예: 실험 끝 블록)에 몰아서 보낼 수 있어요.

- "code": 4글자 이벤트 코드예요(예: 'STIM'). 기본값은 'EVEN'이에요.
- "starttime": 이벤트가 시작된 시간을 초 단위로 지정해요. Screen('Flip')이 돌려준 수직 귀선(vertical retrace) 시간을 넘길 수 있어요. 기본값은 현재 시간이에요.
- "duration": 이벤트 지속 시간을 초 단위로 지정해요. 기본값은 0.001이에요.
- "keycode": 키의 4글자 코드예요(예: 'tria').
- "keyvalue": 키의 값으로 숫자나 문자열을 쓸 수 있어요. keycode-keyvalue 쌍은 임의로 반복할 수 있어요.
