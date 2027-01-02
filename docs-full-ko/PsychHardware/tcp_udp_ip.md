# tcp_udp_ip — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/tcp_udp_ip
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [tcp_udp_ip — 네트워크 통신·원격 MATLAB 제어 폴더 개요](../../docs/PsychHardware/tcp_udp_ip.md)

---

##### > Psychtoolbox > PsychHardware > iViewXToolbox > tcp_udp_ip

`TCP_UDP_IP` — 다른 애플리케이션과의 네트워크 통신 및 원격 MATLAB 제어입니다.

이 버전은 Mario Bergeron, Mike Medeiros의 지원을 받아 Peter Rydesaeter가 제작한 `tcp/udp/ip` Toolbox 버전 2.x입니다. 자세한 내용은 `pnet.c` 파일을 참고하십시오.

`(C) 1998-2002 Peter Rydesaeter, Mitthoegskolan Oestersund`
GNU Public License — 자세한 라이선스 정보는 `pnet.c`를 참고하십시오.

### 포함 파일 목록

- `Contents.m` — 이 도움말 파일입니다.
- `whatsnew.txt` — 버전 이력 및 각 버전의 새로운 기능입니다.
- `todo.txt` — 향후 버전에서 구현할 항목입니다.
- `pnet.m` — `pnet` 사용을 위한 도움말 파일입니다.
- `pnet.c` — `pnet` MEX 파일의 C 소스 파일입니다.
- `pnet.dll` — Windows용 MEX 파일입니다.
- `pnet.mexglx` — Linux 환경의 MATLAB 6.x용 MEX 파일입니다.
- `pnet.mexsol` — Solaris용 MEX 파일입니다.
- `pnet_getvar.m` — 임의의 MATLAB 변수를 수신합니다.
- `pnet_putvar.m` — 임의의 MATLAB 변수를 전송합니다.
- `pnet_remote.m` — MATLAB 세션을 원격 제어합니다.
- `popmail_demo.m` — POP3 메일 서버에서 메일을 가져오는 방법을 보여주는 데모입니다.
- `udp_plotter_demo.m` — UDP 패킷을 수신하는 방법을 보여주는 데모입니다.
- `udp_send_demo.m` — UDP 패킷을 전송하는 방법을 보여주는 데모입니다.
- `webget_demo.m` — 웹 서버에서 웹페이지를 가져오는 방법을 보여주는 데모입니다.
- `webserver_demo.m` — 간단한 웹 서버를 작성하는 방법을 보여주는 데모입니다.
- `tcpip-1.2.4.zip` — 구형 1.x 툴박스의 최신 공개 버전입니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/iViewXToolbox/tcp_udp_ip/Contents.m`
