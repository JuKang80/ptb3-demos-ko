# NetStation('GetNTPSynchronize') — 앰프 내장 NTP 서버와 동기화

- 원문: https://psychtoolbox.org/docs/NetStation
- 확인 날짜: 2026-12-25
- 번역 범위: 메인 페이지 하위 명령 설명 (단독 페이지 미확인)

`NetStation('GetNTPSynchronize', ntpserver)`

앰프 내장 NTP 서버와 EGI N-type 동기화(eci_NTPClockSynch 방식)로 동기화해요. 지금까지는 400 시리즈 앰프와 NetStation 5.3, Linux Psychtoolbox 조합에서만 테스트됐어요. "ntpserver"는 앰프 IP예요(예: '10.10.10.51').

NTP 동기화는 300 시리즈 앰프(NetStation PC를 NTP 서버로 사용)나 다른 NetStation 버전·OS에서도 될 수 있지만 미확인이라, 다른 버전을 테스트했다면 Psychtoolbox 메일링 리스트에 보고해 달라고 안내해요(EGI 포토다이오드와 AV 테스터 박스 필요).

Psychtoolbox 클라이언트 시간을 NTP 서버 시간에 맞출 필요는 없어요. 대신 이벤트 시점에 GetNTP 클라이언트로 현재 NTP 서버(앰프) 시간을 조회해요. 이벤트와 NTP 요청 사이의 지연과 네트워크 지연은 보정되며, 조용한 로컬 네트워크에서는 일반 동기화보다 상당히 정확할 것으로 기대해요.
