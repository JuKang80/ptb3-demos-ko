# NetStation('EventNoAck') — 수신 확인 없이 이벤트 전송

- 원문: https://psychtoolbox.org/docs/NetStation
- 확인 날짜: 2026-12-25
- 번역 범위: 메인 페이지 하위 명령 설명 (단독 페이지 미확인)

`NetStation('EventNoAck' [,code] [,starttime] [,duration] [,keycode1] [,keyvalue1] [...])`

NetStation 호스트에 이벤트를 보내되, 'Event' 버전과 달리 수신 확인(acknowledgement)을 기다리지 않아요. 원문은 이 명령을 완전성을 위해 넣었을 뿐, 수신 확인을 건너뛰는 건 좋은 관행이 아니라고 해요. 시간이 중요한 요소라면 이벤트 명령을 세션 후반(예: 실험 끝 블록)에 몰아서 보낼 수 있어요.

인자는 'Event'와 같아요. "code"는 4글자 이벤트 코드(예: 'STIM', 기본값 'EVEN'), "starttime"은 이벤트가 시작된 시간(초 단위, Screen('Flip')이 돌려준 수직 귀선(vertical retrace) 시간을 넘길 수 있음, 기본값 현재 시간), "duration"은 이벤트 지속 시간(초 단위, 기본값 0.001), "keycode"는 키의 4글자 코드(예: 'tria'), "keyvalue"는 그 값(숫자나 문자열)이며 keycode-keyvalue 쌍은 임의로 반복할 수 있어요.
