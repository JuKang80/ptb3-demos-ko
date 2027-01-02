# pnet — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/pnet
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [pnet — MATLAB TCP·UDP 통신 IO 함수](../../docs/PsychHardware/pnet.md)

---

##### > Psychtoolbox > PsychHardware > iViewXToolbox > tcp_udp_ip

`PNET` — MATLAB에서 TCP 및 UDP 통신을 수행하기 위한 IO 함수입니다.

이 함수는 다양한 옵션/명령으로 호출하여 MATLAB의 TCP/UDP/IP 연결을 조작할 수 있습니다. 다양한 데이터 타입과 바이트 순서(byte order)의 데이터 전송을 지원합니다. 이 함수는 MEX 파일로 구현되어 있습니다(원문 문장은 `"The function is implemented as an MEX-file that needs to be"`에서 중단되어 있습니다).

## 일반 구문 (General syntax)

```matlab
pnet('command',....)          or         pnet command  ....

ppet(con,'command',....)      or         pnet con command ....
```

여기서 `'command'`는 수행할 작업을 지정하는 문자열입니다. `"con"`은 이미 열린 연결/소켓을 가리키는 번호를 담고 있는 연결 핸들러입니다. `"con"`이 `'command'` 앞에 지정된 경우 해당 명령은 그 연결/소켓을 조작하기 위한 것입니다. 연결 핸들러 번호(및 크기 값과 같은 일부 기타 숫자)는 스칼라 값이나 스칼라 숫자를 담은 문자열로 지정할 수 있습니다.

## TCP 연결용 명령 (Commands for TCP connections)

### `tcpconnect`

```matlab
con=pnet('tcpconnect','hostname',port)
```

지정한 `'hostname'`과 `port`로 TCP/IP 연결을 생성합니다. 오류 시 `-1`을, 성공 시 `0` 이상의 정수인 연결 핸들러를 반환합니다. 이 함수 호출은 `"tcp-client"`로 동작할 때 사용됩니다. 이름 조회(namelookup)에 문제가 있어 해석이 잠시 차단될 수 있는 경우를 제외하면 항상 비차단(nonblocking)으로 동작합니다.

### `tcpsocket`

```matlab
sockcon=pnet('tcpsocket',port)
```

로컬 TCP 소켓을 생성하고 포트 번호 `"port"`를 바인딩합니다. 실패 시 `-1`을, 성공 시 연결 핸들러를 반환합니다. 이 소켓에 접속하는 원격 연결을 수락해 가져오려면 `pnet(sockcon,'tcplisten')`을 사용하십시오.

### `tcplisten`

```matlab
con=pnet(sockcon,'tcplisten', ['noblock'] )
```

원격 TCP 연결이 소켓 `"sockcon"`에 접속한 경우, 이 함수는 해당 TCP 연결에 대한 핸들러를 반환합니다. 사용 가능한 원격 연결이 없거나 오류가 발생하면 `-1`을 반환합니다. `'noblock'` 옵션이 지정되거나 `readtimeout` 값(기본값 `inf`)에 도달하지 않는 한 원격 연결이 수립될 때까지 차단(block)됩니다.

### `write`

```matlab
elements=pnet(con,'write', data [,swapping])
```

MATLAB 배열 `"data"`의 모든 원소를 연결 `"con"`에 씁니다. 지원되는 데이터 타입은 `char`, `double`, `single`, `int8`, `int16`, `int32`, `uint8`, `uint16`, `uint32`입니다. `char` 타입 배열은 단일 바이트로 쓰며, 나머지 모든 데이터 타입은 MATLAB 크기 그대로 씁니다. `swapping` 옵션을 지정하지 않으면 기본적으로 바이트가 네트워크 바이트 순서로 스왑됩니다. 스왑 옵션은 다음과 같습니다:
- `'native'`: 스왑 없이 컴퓨터의 네이티브 바이트 순서를 사용합니다.
- `'swap'`: 항상 바이트 순서를 스왑합니다.
- `'network'`: 네트워크 바이트 순서(원문 표기: little endian)를 사용하며 기본값입니다.
- `'intel'`: Intel CPU 바이트 순서(원문 표기: big endian)를 사용합니다.

이 연산은 `writetimeout`(기본값 `inf`)에 도달하거나 모든 원소가 전송될 때까지 차단됩니다. 성공적으로 쓴 원소 개수를 반환합니다.
이 명령은 UDP 패킷에도 사용할 수 있습니다(UDP 섹션 참고).

### `printf`

```matlab
pnet(con,'printf', 'format',.....)
```

형식화된 문자열을 연결 `"con"`으로 출력합니다. 형식 문자열과 후속 인자를 처리하는 데 `SPRINTF`가 사용됩니다. 자세한 내용은 `SPRINTF` 도움말을 참고하십시오. `writetimeout`까지 차단되며 성공적으로 쓴 문자 수를 반환합니다.
이 명령은 UDP 패킷에도 사용할 수 있습니다(UDP 섹션 참고).

### `read`

```matlab
data=pnet(con,'read' [,size] [,datatype] [,swapping] [,'view'] [,'noblock'])
```

연결에서 원소 배열을 읽습니다. `'noblock'` 옵션을 사용하지 않으면 타임아웃(기본값 `inf`)에 도달하거나, 지정한 `"size"`에 도달하거나, 상대방(peer)이 연결을 끊을 때까지 차단됩니다. 지정한 `"size"`(기본값 `65536`)는 스칼라이거나 읽을 다차원 배열의 차원 길이를 지정하는 벡터일 수 있습니다. `size`가 스칼라(예: `[10]`)이면 사용 가능한 원소에 따라 0~10개의 원소를 행 벡터로 반환합니다. `size`가 벡터(예: `[1 10]` 또는 `[5 5 5]`)이면 모든 원소가 사용 가능할 때 배열을 반환하고, 그렇지 않으면 빈 배열을 반환합니다. `datatype` 옵션은 데이터 타입 이름을 담은 문자열이며, 지정하지 않으면 기본값은 `'char'`입니다. 지원되는 데이터 타입은 `'write'` 명령과 동일합니다. `"swapping"` 옵션도 `'read'` 명령에서 동일하게 동작합니다. `'view'` 옵션은 사용 가능한 데이터의 "미리보기(preview)"를 제공하며 모든 데이터를 읽기 버퍼에 그대로 남겨 둡니다. `'noblock'`과 함께 사용하면 차단 없이 현재 얼마나, 무엇이 사용 가능한지 확인할 수 있는 강력한 명령입니다.
이 명령은 UDP 패킷에도 사용할 수 있습니다(UDP 섹션 참고).

### `readline`

```matlab
str=pnet(con,'readline' [,limitsize] [,'view'] [,'noblock'])
```

이 명령은 `'read'`와 비슷하게 동작하지만 개행 문자(코드=10)에 도달할 때까지 문자열을 읽습니다. 개행 문자(및 바로 앞에 캐리지 리턴 문자 코드=13이 있는 경우 그것도 포함)를 제외한 문자열을 반환합니다. 문자열 줄이 `"limitsize"`보다 길면 해당 길이에서 줄이 분할됩니다. `limitsize`의 기본값은 `65536`입니다. 완전한 한 줄의 문자가 사용 가능하거나 `'noblock'`이 지정되지 않는 한 `readtimeout`에 도달할 때까지 차단됩니다. `'view'` 옵션은 반환된 문자를 읽기 버퍼에 남겨 둡니다.
이 명령은 UDP 패킷에도 사용할 수 있습니다(UDP 섹션 참고).

### `readtofile`

```matlab
ret=pnet(con,'readtofile','filename'[,bytes][,'view'][,'noblock'][,'append'])
```

지정한 바이트 수 `"bytes"`만큼의 데이터를 읽어 `'filename'` 파일에 저장합니다. 연결에서 파일로 성공적으로 옮긴 바이트 수를 반환합니다. 옵션 문자열 `'append'`를 지정하면 파일 끝에 데이터를 추가하며, 그렇지 않으면 파일을 덮어씁니다. `'view'`, `'noblock'` 및 타임아웃은 앞서 설명한 읽기 연산과 동일하게 동작합니다.
이 명령은 UDP 패킷에도 사용할 수 있습니다(UDP 섹션 참고).

### `writefromfile`

```matlab
ret=pnet(con,'writefromfile','filename'[[,start] ,len])
```

파일에서 데이터를 읽어 연결에 씁니다. `"start"`와 `"len"`으로 구간을 지정하지 않으면 파일 전체를 전송합니다. 실패 시 `-1`을 반환합니다.
이 명령은 UDP 패킷에도 사용할 수 있습니다(UDP 섹션 참고).

### `status`

```matlab
stat=pnet(con,'status')
```

연결/소켓의 상태를 알려주는 숫자를 반환합니다. 연결 또는 소켓의 종류마다 서로 다른 숫자가 반환됩니다(`pnet.c` 상단의 `#define` 정의 참고). 가장 중요한 상태는 상대방이 연결을 끊었을 때 상태 값이 `0`이고, 그 외에는 `0`보다 크다는 점입니다.
이 명령은 UDP 패킷에도 사용할 수 있습니다(UDP 섹션 참고).

### `setreadtimeout`

```matlab
stat=pnet(con,'setreadtimeout',sec)
```

`"sec"` 값은 읽기(`read`) 및 수신 대기(`listen`) 명령이 타임아웃되기 전까지 얼마나 오래 차단되는지 지정합니다. 단위는 부동소수점으로 지정하는 초이며, 예를 들어 `0.1`을 지정하면 최대 0.1초 동안 차단됩니다. `readtimeout`을 `0`으로 설정하는 것은 이후의 모든 `'read'` 또는 `'listen'` 호출에 `'noblock'` 옵션을 추가하는 것과 동일합니다.
이 명령은 UDP 패킷에도 사용할 수 있습니다(UDP 섹션 참고).

### `setwritetimeout`

```matlab
stat=pnet(con,'setwritetimeout',sec)
```

`"sec"` 값은 `'write'` 명령이 타임아웃되기 전까지 얼마나 오래 차단되는지 지정합니다. 단위는 부동소수점으로 지정하는 초이며, 예를 들어 `0.1`을 지정하면 최대 0.1초 동안 차단됩니다.
이 명령은 UDP 패킷에도 사용할 수 있습니다(UDP 섹션 참고).

### `gethost`

```matlab
[ip,port]=pnet(con,'gethost')
```

이 명령 호출은 해당 연결/소켓과 (가장 최근에) 연관된 원격 호스트의 IP 번호와 포트 번호를 반환합니다. `'tcplisten'` 이후에는 클라이언트의 IP 및 포트 번호를 얻을 수 있습니다. `'tcpconnect'` 이후에는 자신이 접속한 IP 및 포트를 얻을 수 있습니다. UDP 소켓의 경우 `'readpacket'`, `'writepacket'`(연결되지 않은 경우), 또는 `'udpconnect'` 중 가장 최근 작업의 원격 IP와 포트를 반환합니다.

### `close`

```matlab
pnet(con,'close')
```

TCP 연결, TCP 소켓 또는 UDP 소켓을 닫습니다. 원격 호스트 측에서 연결이 끊어진 것이 감지된 경우라도 모든 소켓 또는 연결 사용을 마친 뒤에는 반드시 이 명령을 호출해야 합니다.
이 명령은 UDP 소켓에도 사용해야 합니다(UDP 섹션 참고).

### `closeall`

```matlab
pnet('closeall')
```

현재 MATLAB 세션에서 사용 중인 모든 `pnet` 연결/소켓을 닫습니다.

## UDP 패킷 (UDP packets)

`PNET`을 사용하면 UDP 패킷을 송수신할 수 있습니다. TCP 연결과 동일한 읽기/쓰기 명령을 사용할 수 있지만, 연산이 항상 비차단으로 동작하고 데이터가 메모리 내의 읽기/쓰기 버퍼에 저장된다는 차이가 있습니다. 쓰기 버퍼에 생성된 UDP 패킷은 `pnet(sock,'writepacket'...)`으로 전송할 수 있습니다. 또한 읽기 명령으로 내용을 읽기 전에 `pnet(sock,'readpacket')`으로 새 패킷을 수신할 수 있습니다. 크기 제한은 네트워크가 전송할 수 있는 UDP 패킷의 크기에 따라 결정되지만, 약 65500바이트가 최대치입니다.

### `udpsocket`

```matlab
sock=pnet('udpsocket',port);
```

UDP 소켓을 생성하고 UDP 포트에 바인딩합니다. 이 소켓을 통해 해당 UDP 포트로 오는 UDP 패킷을 수신할 수 있으며, 이 소켓을 송신지 주소(source address)로 삼아 UDP 패킷을 전송할 수 있습니다. 실패 시 `-1`을, 성공 시 `0` 이상의 핸들러를 반환합니다. 이 소켓의 쓰기 버퍼에 UDP 패킷을 작성해 둔 뒤 나중에 `'writepacket'` 명령으로 전송할 수 있습니다.

### `udpconnect`

```matlab
pnet(sock,'udpconnect','hostname',port);
```

이 명령을 사용하여 UDP 소켓에 목적지 호스트와 포트를 연결할 수 있으며, 이렇게 하면 이후 `'writepacket'` 명령 호출 시 `'hostname'`과 `port` 인자를 전달하지 않아도 됩니다.

### `writepacket`

```matlab
pnet(sock,'writepacket' [,'hostname',port]);
```

소켓의 쓰기 버퍼 내용을 UDP 패킷으로 전송합니다. UDP 소켓이 연결되어 있지 않다면 `'hostname'`과 `port`를 반드시 제공해야 하며, 연결되어 있다면 해당 인자는 무시됩니다.

### `readpacket`

```matlab
size=pnet(sock,'readpacket'[,maxsize][,'noblock']);
```

UDP 소켓 `"sock"`에서 다음으로 들어오는 UDP 패킷을 읽습니다. `'noblock'`이 옵션으로 주어지지 않는 한 `readtimeout`에 도달하거나 다음 UDP 패킷이 수신될 때까지 차단됩니다. 선택적 인자 `"maxsize"`는 패킷 크기를 제한합니다. 패킷은 소켓의 읽기 버퍼에 저장되며, 이후 TCP 연결과 동일한 명령으로 버퍼에서 읽을 수 있습니다. 새 패킷을 수신하면 이전 패킷에서 사용하지 않은 오래된 데이터는 폐기됩니다.

## 일반 대체 구문 (General alternative syntax)

```matlab
pnet 1 write Hello_World
```

위 구문은 아래와 동일합니다:

```matlab
pnet(1,'write','Hello_World')
```

연결 핸들러와 포트 번호 같은 숫자는 대부분의 경우 문자열로 지정할 수 있습니다. 이 구문은 일반적으로 모든 변형 호출에서 동작하며, MATLAB 프롬프트에서 대화형으로 TCP 연결과 UDP 패킷을 실험할 때 입력하기 쉽고 유용합니다.

### 관련 항목 (See also)

`PNET_REMOTE`, `PNET_PUTVAR`, `PNET_GETVAR`, `WEBGET_DEMO`, `POPMAIL_DEMO`, `UDP_PLOTTER_DEMO`, `UDP_SEND_DEMO`, `WEBSERVER_DEMO`

행운을 빌며 즐겁게 사용하십시오! :-)
Peter Rydesaeter, Mitthoegskolan (Mid Sweden University) campus Oestersund, SWEDEN

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/iViewXToolbox/tcp_udp_ip/pnet.m`
