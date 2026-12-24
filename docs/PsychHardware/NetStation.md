# NetStation — EGI NetStation EEG 기록 시스템 제어

- 원문: https://psychtoolbox.org/docs/NetStation
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (기여자 이력은 요약)

TCP/IP 네트워크 연결로 EGI NetStation EEG 기록 시스템을 기본 제어하는 함수예요. 일반 문법은 `[status, errormsg] = NetStation('command', ...)`이고, status가 0이면 명령이 성공한 것이며, 아니면 errormsg 문자열에 오류 메시지가 들어 있어요.

주요 명령:

- `NetStation('Connect', host [, port])` — NetStation 호스트 컴퓨터에 TCP/IP 연결을 맺어요. host는 호스트 이름 문자열(예: 'anything.com'이나 IP 주소)이고, port 기본값은 55513이에요.
- `NetStation('Disconnect')` — 호스트와의 연결을 끊어요.
- `NetStation('Synchronize' [, SynchLimit])` — 연결된 호스트와 동기화해요. SynchLimit는 허용 최대 차이로 단위는 밀리초, 기본값은 2.5ms예요.
- `NetStation('GetNTPSynchronize', ntpserver)` — 앰프 내장 NTP 서버와 EGI N-type 동기화(eci_NTPClockSynch 방식)로 동기화해요. 지금까지는 400 시리즈 앰프 + NetStation 5.3 + Linux Psychtoolbox 조합에서만 테스트됐고, ntpserver는 앰프 IP(예: '10.10.10.51')예요. 300 시리즈 앰프(NetStation PC를 NTP 서버로 사용)나 다른 버전·OS에서도 될 수 있지만 미확인이라, 테스트했다면 메일링 리스트에 보고해 달라고 안내해요(EGI 포토다이오드와 AV 테스터 박스 필요). Psychtoolbox 클라이언트 시간을 NTP 서버 시간에 맞출 필요는 없고, 이벤트 시점에 GetNTP 클라이언트로 앰프 시간을 조회해요. 이벤트와 NTP 요청 사이의 지연과 네트워크 지연은 보정되며, 조용한 로컬 네트워크에서는 일반 동기화보다 상당히 정확할 것으로 기대해요.
- `NetStation('StartRecording')` / `NetStation('StopRecording')` — 기록 시작·종료를 지시해요.
- `NetStation('Event' [,code] [,starttime] [,duration] [,keycode1] [,keyvalue1] [...])` — 호스트에 이벤트를 보내요. 'EventNoAck' 변형은 수신 확인(acknowledgement)을 기다리지 않는데, 원문은 완전성을 위해 넣었을 뿐 확인을 건너뛰는 건 좋은 관행이 아니라고 해요. 시간이 중요하면 이벤트 명령을 세션 후반(예: 실험 끝 블록)에 몰아서 보낼 수 있어요. code는 4글자 이벤트 코드(예: 'STIM', 기본값 'EVEN'), starttime은 이벤트가 시작된 시간(초 단위, Screen('Flip')이 돌려준 수직 귀선(vertical retrace) 시간을 넘길 수 있음, 기본값 현재 시간), duration은 이벤트 지속 시간(초 단위, 기본값 0.001), keycode는 4글자 키 코드(예: 'tria'), keyvalue는 그 값(숫자나 문자열)이며 키-값 쌍은 임의로 반복할 수 있어요.
- `NetStation('FlushReadbuffer')` — 읽기 버퍼를 비워요.

내부적으로는 통신 지연을 낮추도록 수정한 TCP/UDP/IP Toolbox 2.0.5(서드파티 GPL 오픈소스 툴박스, Psychtoolbox에 포함)를 써요. Gergely Csibra가 2006–2008년에 개발·기여했고 Rick Gilmore의 2005년 루틴이 기반이며, 이후 여러 기여자가 PC·Intel Mac 적응, int16 외 자료 전송, GetNTPSynchronize 추가 등을 맡았어요.

[역주] 원문의 "succesfully"는 successfully의 오타예요.
