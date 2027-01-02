# tcpip — iViewXToolbox TCP/IP 툴박스 개요

> 📘 원문 번역본: [tcpip — 원문 충실 번역](../../docs-full-ko/PsychHardware/tcpip.md)

- 원문: https://psychtoolbox.org/docs/tcpip
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (구성 파일 목록 포함, 라이선스 문구는 요약)

Tcpip 툴박스 버전 1.2.x, 2000-12-14, MATLAB 5.x 6.x용이에요. 원문은 "Copyrigtht (C) Peter Rydesaeter 1998 - 2000, Mitthoegskolan, SWEDEN"이라고 적어요.
[역주] Copyright의 오타예요. GNU General Public License 버전 2 또는 그 이후 버전 조건으로 재배포·수정할 수 있는 자유 소프트웨어이며, 상품성이나 특정 목적 적합성에 대한 보증 없이 제공된다고 해요.

주 구현은 Peter Rydesaeter, Windows 지원 구현은 Mario Bergeron이 맡았어요. 인터넷으로 tcpip 연결을 하고 matlab에서 데이터를 보내고 받는 툴박스이며, 핵심은 mex 파일이에요. 원문은 "Seams to Works well"이라고 적어요.
[역주] Seems to work well의 오표기예요. Linux(intel)용 matlab, Windows 95(98?), Windows NT, Solaris에서 잘 동작하는 것으로 보이며, 어떤 unix 시스템에서도 쉽게 컴파일할 수 있어야 한다고 해요.

이 툴박스로 matlab과 tcpip 연결을 하고 인트라넷/인터넷으로 matlab 프로세스 사이 또는 다른 응용과 데이터를 전송할 수 있어요. tcpip_open으로 원격 연결을 하고, 다른 모든 명령에 쓰는 반환 핸들러 번호를 받아요. tcpip_servsocket은 다중 연결 서버로 동작할 때 써요. tcpip_servopen과 tcpip_write를 빼면 모든 I/O 연산은 비차단(non blocking)이에요.

## 구성

- Contents: 이 도움말 파일이에요.
- tcpip_close: 열린 tcpip 연결을 닫아요.
- tcpip_open: 새 tcpip 연결을 열어요.
- tcpip_read: 파이프에서 바이트 배열을 읽어요.
- tcpip_readln: 완전한 줄이 있으면 문자(바이트) 한 줄을 읽어요. 원문은 "if their is a complete"라고 적어요.
[역주] there의 오타이고 문장이 완성되지 않았어요.
- tcpip_sendfile: 연결로 파일을 받아 주는 "tcpip_getfile"에 파일을 보내요. 원문은 "throw"라고 적어요.
[역주] through의 오타로 보여요.
- tcpip_getfile: 보내는 "tcpip_sendfile"에서 데이터를 받아 파일에 저장해요. 원문은 "Receives a data"라고 적어요.
[역주] a data는 문법상 어색한 표기예요.
- tcpip_sendvar: matlab 변수를 보내요.
- tcpip_getvar: matlab 변수를 받아요.
- tcpip_feval: 원격/병렬 "feval"로 다른 기계에서 함수를 원격 실행해요. 원문은 "paralell"이라고 적어요.
[역주] parallel의 오타예요.
- tcpip_feval_end: tcpip_feval에서 원격 반환 인자를 받아요.
- tcpip_feval_server: tcpip_feval에 대응하는 서버 함수예요.
- tcpip_calc_server: tcpip_serveropen 등을 포함한 완전한 tcpip_feval_server예요. 원문은 "includning"이라고 적어요.
[역주] including의 오타예요.
- tcpip_servopen: 구식이에요. 호환성용으로만 써요. 연결을 차단하며 기다려요. 원문은 "connetion"이라고 적어요.
[역주] connection의 오타예요.
- tcpip_servsocket: 포트에 바인딩된 소켓을 만들어 연결을 기다려요. 원문은 "binded"라고 적어요.
[역주] bound의 오표기예요.
- tcpip_listen: tcpip_servsocket에 연결된 연결을 확인하거나 받아요.
- tcpip_status: 열린 연결의 상태를 반환해요. 끊긴 연결을 감지해요.
- tcpip_viewbuff: 수신 버퍼에 뭐가 있는지 반환하지만 비우지는 않아요. 원문은 "whats"라고 적어요.
[역주] what's의 오표기예요.
- tcpip_write: 연결로 바이트 배열을 보내요.
- popmail_demo: pop 메일 서버에서 메일을 읽는 데모 프로그램이에요.
- webserver_demo: matlab 계산을 하는 작은 웹서버로서의 Matlab이에요.
- tcpipmex.c: 이 툴박스의 핵심인 mex 파일의 C 소스예요.
- tcpipmex: 플랫폼용으로 .c 파일을 mex로 컴파일하는 m 파일이에요.
- tcpipmex.dll: Windows 95/98, Windows NT용 mex 파일(.dll 파일)이에요.
- tcpipmex.mexlx: Intel Linux matlab 5.x용 mex 파일이에요.
- tcpipmex.mexglx: Intel Linux matlab 6.x용 mex 파일이에요.
- tcpipmex.mexsol: Sparc Solaris용 mex 파일이에요.
- whatsnew.txt: 버전 사이 변경 사항 정보예요.
