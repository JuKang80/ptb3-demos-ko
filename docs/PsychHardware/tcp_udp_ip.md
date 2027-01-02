# tcp_udp_ip — 네트워크 통신·원격 MATLAB 제어 폴더 개요

> 📘 원문 번역본: [tcp_udp_ip — 원문 충실 번역](../../docs-full-ko/PsychHardware/tcp_udp_ip.md)

- 원문: https://psychtoolbox.org/docs/tcp_udp_ip
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (구성 파일 목록 포함)

다른 응용과의 네트워크 통신과 원격 matlab 제어를 위한 폴더예요. 원문은 "Network comunication with other applic. & remote matlab control"이라고 적어요.
[역주] comunication은 communication의 오타예요. Peter Rydesaeter의 tcp/udp/ip Toolbox 버전 2.x이며 Mario Bergeron, Mike Medeiros가 지원했어요. 자세한 정보는 pnet.c 파일을 보라고 해요. 원문은 "Se the pnet.c file"이라고 적어요.
[역주] Se는 See의 오타로 보여요. 저작권은 (C) 1998-2002 Peter Rydesaeter, Mitthoegskolan Oestersund이고, GNU Public License를 따르며 라이선스 정보는 pnet.c를 보라고 해요. 여기서도 "Se pnet.c"라고 적어요.

## 구성

- Contents.m: 이 도움말 파일이에요.
- whatsnew.txt: 버전 이력, 각 버전의 새 내용이에요.
- todo.txt: 다음 버전에서 할 일이에요.
- pnet.m: pnet 사용법 도움말 파일이에요.
- pnet.c: pnet mex 파일의 C 소스 파일이에요.
- pnet.dll: Windows용 mex 파일이에요.
- pnet.mexglx: Linux에서 matlab 6.x용 mex 파일이에요.
- pnet.mexsol: Solaris용 mex 파일이에요.
- pnet_getvar.m: matlab 변수를 받아요.
- pnet_putvar.m: matlab 변수를 보내요.
- pnet_remote.m: matlab 세션을 원격 제어해요.
- popmail_demo.m: POP3 메일 서버에서 메일을 가져오는 데모예요. 원문은 "Demo of how to get to of mail"이라고 적어요.
[역주] 문장이 어색해 정확한 원뜻은 미확인이에요.
- udp_plotter_demo.m: UDP 패킷을 받는 데모예요.
- udp_send_demo.m: UDP 패킷을 보내는 데모예요.
- webget_demo.m: 웹서버에서 웹페이지를 가져오는 데모예요.
- webserver_demo.m: 작은 웹서버를 쓰는 방법을 보여 주는 데모예요.
- tcpip-1.2.4.zip: 구 1.x 툴박스의 최신 공개 버전이에요. 원문은 "Lates public version of the old 1.x tb"라고 적어요.
[역주] Lates는 Latest의 오타로 보여요.
