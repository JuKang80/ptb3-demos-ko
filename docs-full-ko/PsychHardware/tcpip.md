# tcpip — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/tcpip
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [tcpip — iViewXToolbox TCP/IP 툴박스 개요](../../docs/PsychHardware/tcpip.md)

---

##### > Psychtoolbox > PsychHardware > iViewXToolbox > tcp_udp_ip > tcpip

MATLAB 5.x, 6.x용 `Tcpip` 툴박스 버전 1.2.x (2000-12-14)

`Copyright (C) Peter Rydesaeter 1998 - 2000, Mitthoegskolan, SWEDEN`

이 프로그램은 자유 소프트웨어입니다. Free Software Foundation이 발행한 GNU General Public License 버전 2 또는(사용자의 선택에 따라) 그 이후 버전의 조건에 따라 재배포하거나 수정할 수 있습니다.

이 프로그램은 유용하게 사용되기를 바라며 배포되지만, 상품성이나 특정 목적에의 적합성에 대한 묵시적 보증을 포함한 어떠한 보증도 없이 제공됩니다. 자세한 내용은 GNU General Public License를 참고하십시오.

이 프로그램과 함께 GNU General Public License 사본을 받았어야 합니다. 그렇지 않은 경우 Free Software Foundation, Inc., 59 Temple Place - Suite 330, Boston, MA 02111-1307, USA로 서면 요청하십시오.

이 프로그램을 사용하거나 개선한 경우 작성자에게 이메일을 보내 주십시오.

### 주요 구현 / Windows 지원 구현

- **주요 구현**: Peter Rydesaeter, Mitthoegskolan, Oestersund, Sweden (`e-mail: Peter.Rydesater@ite.mh.se`)
- **Windows 지원 구현**: Mario Bergeron, LYR Signal Processing, Quebec, Canada (`e-mail: Mario.Bergeron@lyre.qc.ca`)

### 개요

인터넷을 통해 TCP/IP 연결을 수행하고 MATLAB과 데이터를 송수신하기 위한 툴박스입니다.

이 툴박스의 핵심은 MEX 파일입니다. Linux(Intel), Windows 95(98?), Windows NT 및 Solaris용 MATLAB에서 잘 동작하는 것으로 보입니다. 모든 Unix 시스템에서 쉽게 컴파일할 수 있습니다.

이 툴박스를 사용하면 MATLAB에서 TCP/IP 연결을 수행하여 인트라넷/인터넷을 통해 MATLAB 프로세스 간 또는 다른 애플리케이션과 데이터를 전송할 수 있습니다.

원격 연결을 수행하려면 `tcpip_open`을 사용하며, 반환되는 핸들러 번호는 다른 모든 명령에 사용됩니다. 다중 연결 서버로 동작하려면 `tcpip_servsocket`을 사용합니다. `tcpip_servopen`과 `tcpip_write`를 제외한 모든 I/O 연산은 비차단(non-blocking)입니다.

### 포함 항목

- `Contents` — 이 도움말 파일입니다.
- `tcpip_close` — 열려 있는 `tcpip` 연결을 닫습니다.
- `tcpip_open` — 새 `tcpip` 연결을 엽니다.
- `tcpip_read` — 파이프에서 바이트 배열을 읽습니다.
- `tcpip_readln` — 완전한 한 줄이 있는 경우 문자(바이트) 한 줄을 읽습니다.
- `tcpip_sendfile` — 연결을 통해 수신 측 `"tcpip_getfile"`로 파일을 전송합니다.
- `tcpip_getfile` — 송신 측 `"tcpip_sendfile"`에서 데이터를 수신하여 파일로 저장합니다.
- `tcpip_sendvar` — MATLAB 변수를 전송합니다.
- `tcpip_getvar` — MATLAB 변수를 가져옵니다.
- `tcpip_feval` — 원격/병렬 `"feval"`로, 다른 머신에서 함수를 원격 실행합니다.
- `tcpip_feval_end` — `tcpip_feval`로부터 원격 반환 인자를 가져옵니다.
- `tcpip_feval_server` — `tcpip_feval`에 대응하는 서버 함수입니다.
- `tcpip_calc_server` — `tcpip_serveropen` 등을 포함하는 완전한 `tcpip_feval_server`입니다.
- `tcpip_servopen` — 구버전(OLD)! 호환성 유지용일 뿐입니다. 연결을 차단(blocking) 대기합니다.
- `tcpip_servsocket` — 포트에 바인딩되어 연결을 대기하는 소켓을 생성합니다.
- `tcpip_listen` — `tcpip_servsocket`에 접속된 연결을 확인/획득합니다.
- `tcpip_status` — 열린 연결의 상태를 반환합니다. 끊어진 연결을 감지합니다.
- `tcpip_viewbuff` — 수신 버퍼에 있는 내용을 반환하지만 버퍼를 비우지 않습니다.
- `tcpip_write` — 연결로 바이트 배열을 전송합니다.
- `popmail_demo` — POP 메일 서버에서 메일을 읽어 오는 데모 프로그램입니다.
- `webserver_demo` — MATLAB 계산을 수행하는 소형 웹 서버로서의 MATLAB 데모입니다.
- `tcpipmex.c` — 이 툴박스의 핵심인 MEX 파일의 C 소스입니다.
- `tcpipmex` — 사용 중인 플랫폼에 맞게 `.c` 파일을 MEX로 컴파일하는 m-파일입니다.
- `tcpipmex.dll` — Windows 95/98, Windows NT용 MEX 파일(`.dll` 파일)입니다.
- `tcpipmex.mexlx` — Intel Linux MATLAB 5.x용 MEX 파일입니다.
- `tcpipmex.mexglx` — Intel Linux MATLAB 6.x용 MEX 파일입니다.
- `tcpipmex.mexsol` — Sparc Solaris용 MEX 파일입니다.
- `whatsnew.txt` — 버전 간 변경 사항에 대한 정보입니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/iViewXToolbox/tcp_udp_ip/tcpip/Contents.m`
