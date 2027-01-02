# pnet — MATLAB TCP·UDP 통신 IO 함수

> 📘 원문 번역본: [pnet — 원문 충실 번역](../../docs-full-ko/PsychHardware/pnet.md)

- 원문: https://psychtoolbox.org/docs/pnet
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (TCP·UDP 명령 전체 요지)

PNET은 matlab에서 TCP와 UDP 통신을 하는 IO 함수예요. 원문은 "comunation"이라고 적어요.
[역주] communication의 오타예요. 서로 다른 옵션/명령으로 호출해 matlab의 tcp/udp/ip 연결을 조작할 수 있고, 서로 다른 데이터 타입과 바이트 순서를 지원해요. MEX 파일로 구현됐으며, 원문 설명은 "needs to be"에서 끊겨 있어요.
[역주] 무엇이 필요한지는 원문에서 완성되지 않아 미확인이에요.

## 일반 구문

```matlab
pnet('command',....)          or         pnet command  ....
ppet(con,'command',....)      or         pnet con command ....
```

원문 둘째 줄은 "ppet"이라고 적어요.
[역주] pnet의 오타로 보여요. 'command'는 무엇을 할지 지정하는 문자열이에요. "con"은 이미 열린 연결/소켓을 가리키는 번호를 담은 연결 핸들러예요. "con"이 'command' 앞에 지정되면 그 연결/소켓을 조작하는 명령이에요. 연결 핸들러 번호(와 크기 값 같은 다른 숫자 일부)는 스칼라 값이나 스칼라 숫자를 담은 문자열로 지정할 수 있어요.

## TCP 연결 명령

- `con=pnet('tcpconnect','hostname',port)`: 지정한 'hostname'과 port로 tcp/ip 연결을 만들어요. 오류면 -1, 성공하면 0 이상의 정수인 연결 핸들러를 반환해요. 원문은 "conection"이라고 적어요.
[역주] connection의 오타예요. "tcp-client"로 동작할 때 쓰는 호출이에요. 이름 조회에 문제가 있어 해석이 잠시 막힐 수 있는 경우를 빼면 항상 비차단이에요. 원문은 "alway", "their is"라고 적어요.
[역주] always, there의 오타예요.
- `sockcon=pnet('tcpsocket',port)`: 로컬 tcpsocket을 만들고 port 번호를 바인딩해요. 실패하면 -1, 성공하면 연결 핸들러를 반환해요. 원문은 "rerurns"라고 적어요.
[역주] returns의 오타예요. 이 소켓에 연결하는 원격 연결을 가져오려면 pnet(sockcon,'tcplisten')를 써요.
- `con=pnet(sockcon,'tcplisten', ['noblock'])`: 원격 tcp 연결이 소켓 "sockcon"에 연결했으면 그 tcp 연결의 핸들러를 반환해요. 사용 가능한 원격 연결이 없거나 오류면 -1을 반환해요. 'noblock' 옵션을 지정하거나 readtimeout 값(기본값 inf)에 닿지 않으면 원격 연결이 성립할 때까지 막혀요.
- `elements=pnet(con,'write', data [,swapping])`: matlab 배열 "data"의 모든 원소를 연결 "con"에 써요. 지원 데이터 타입은 char, double, single, int8, int16, int32, uint8, uint16, uint32예요. char 타입 배열은 단일 바이트로 쓰고, 다른 데이터 타입은 matlab 크기로 써요. swapping 옵션을 지정하지 않으면 기본으로 바이트를 네트워크 바이트 순서로 스왑해요. swapping 옵션은 'native'(스왑 없이 컴퓨터 네이티브 바이트 순서), 'swap'(항상 바이트 순서 스왑), 'network'(네트워크 바이트 순서(리틀 엔디언) 사용, 기본값), 'intel'(intel CPU 바이트 순서(빅 엔디언) 사용)이에요. 원문은 "allways"라고 적어요.
[역주] always의 오타예요. 또 네트워크 바이트 순서를 리틀 엔디언, intel을 빅 엔디언이라고 적은 것은 일반적인 정의와 반대라 원문 표기 그대로 옮겼어요. 이 연산은 writetimeout(기본값 inf)에 닿거나 모든 원소가 전송될 때까지 막혀요. 성공적으로 쓴 원소 수를 반환해요. 원문은 "successfull"이라고 적어요.
[역주] successful의 오타예요. UDP 패킷에도 쓸 수 있어요.
- `pnet(con,'printf', 'format',.....)`: 연결 "con"에 형식화된 문자열을 출력해요. SPRINTF로 형식 문자열과 뒤 인자를 처리해요. writetimeout까지 막히고 성공적으로 쓴 문자 수를 반환해요. 원문은 "formated", "Se", "succesfull"이라고 적어요.
[역주] formatted, See, successful의 오타예요. UDP 패킷에도 쓸 수 있어요.
- `data=pnet(con,'read' [,size] [,datatype] [,swapping] [,'view'] [,'noblock'])`: 연결에서 원소 배열을 읽어요. 'noblock' 옵션을 쓰지 않으면 타임아웃(기본값 inf)에 닿거나, 지정한 "size"에 닿거나, 상대가 연결을 끊을 때까지 막혀요. 지정한 "size"(기본값 65536)는 스칼라이거나 읽을 다차원 배열의 차원 길이를 지정하는 벡터일 수 있어요. 원문은 "dimentions", "multidimentional"이라고 적어요.
[역주] dimensions, multidimensional의 오타예요. size가 스칼라(예: [10])면 사용 가능한 원소에 따라 0~10개 원소를 행 벡터로 반환해요. 원문은 "rowvector", "depening"이라고 적어요.
[역주] row vector, depending의 오표기예요. size가 벡터(예: [1 10]이나 [5 5 5])면 모든 원소가 사용 가능할 때 배열을 반환하고, 아니면 빈 배열을 반환해요. datatype 옵션은 데이터 타입 이름을 담은 문자열이고, 지정하지 않으면 기본값은 'char'예요. 지원 데이터 타입은 'write' 명령과 같아요. "swapping" 옵션도 'read' 명령에서 같아요. 'view' 옵션은 사용 가능한 것의 "미리보기"를 주고, 모든 데이터는 읽기 버퍼에 남아요. 'noblock'과 조합하면 막히지 않고 지금 얼마나, 무엇이 사용 가능한지 확인하는 강력한 명령이에요. 원문은 "powerfull"이라고 적어요.
[역주] powerful의 오타예요. UDP 패킷에도 쓸 수 있어요.
- `str=pnet(con,'readline' [,limitsize] [,'view'] [,'noblock'])`: 'read'처럼 동작하지만 개행 문자(코드=10)에 닿을 때까지 문자 문자열을 읽어요. 개행 문자 없이, 또는 바로 앞에 캐리지 리턴 문자(코드=13)가 있으면 그것도 없이 문자열을 반환해요. 원문은 "carage"라고 적어요.
[역주] carriage의 오타예요. 문자 줄이 "limitsize"보다 길면 그 길이에서 줄을 나눠요. 원문은 "splited"라고 적어요.
[역주] split의 오표기예요. limitsize 기본값은 65536이에요. 완전한 문자 줄이 사용 가능하거나, 'noblock'을 지정해 readtimeout에 닿을 때까지 막혀요. 'view' 옵션도 반환한 문자를 읽기 버퍼에 남겨요. UDP 패킷에도 쓸 수 있어요.
- `ret=pnet(con,'readtofile','filename'[,bytes][,'view'][,'noblock'][,'append'])`: 지정한 "bytes" 수의 데이터를 파일 'filename'에 읽어요. 연결에서 파일로 옮긴 성공 바이트 수를 반환해요. 'append' 옵션 문자열을 지정하면 파일 끝에 데이터를 덧붙이고, 아니면 파일을 덮어써요. 원문은 "th the end"라고 적어요.
[역주] to the end의 오표기로 보여요. 'view', 'noblock', 타임아웃은 앞서 설명한 읽기 연산처럼 동작해요. UDP 패킷에도 쓸 수 있어요.
- `ret=pnet(con,'writefromfile','filename'[[,start] ,len])`: 파일에서 데이터를 읽어 연결에 써요. "start"와 "len"이 구간을 지정하지 않으면 파일 전체를 전송해요. 원문은 "of not"이라고 적어요.
[역주] if not의 오표기로 보여요. 실패하면 -1을 반환해요. UDP 패킷에도 쓸 수 있어요.
- `stat=pnet(con,'status')`: 연결/소켓 상태를 알려 주는 숫자를 반환해요. 연결이나 소켓 종류마다 다른 숫자이며 pnet.c 맨 위의 #define을 보라고 해요. 원문은 "se"라고 적어요.
[역주] see의 오타예요. 가장 중요한 상태는 상대가 연결을 끊으면 상태 값이 0이고, 아니면 0보다 크다는 거예요. 원문은 "disconnect"라고 적어요.
[역주] disconnected의 오표기로 보여요. UDP 패킷에도 쓸 수 있어요.
- `stat=pnet(con,'setreadtimeout',sec)`: "sec" 값은 읽기·listen 명령이 타임아웃되기 전까지 얼마나 막히는지 지정해요. 단위는 부동소수점으로 지정한 초라서, 예를 들어 최대 0.1초 차단을 지정할 수 있어요. 원문은 "floting"이라고 적어요.
[역주] floating의 오타예요. readtimeout을 0으로 설정하는 것은 뒤의 모든 'read'나 'listen' 호출에 'noblock' 옵션을 더하는 것과 같아요. 원문은 "followinging"이라고 적어요.
[역주] following의 오타예요. UDP 패킷에도 쓸 수 있어요.
- `stat=pnet(con,'setwritetimeout',sec)`: "sec" 값은 'write' 명령이 타임아웃되기 전까지 얼마나 막히는지 지정해요. 단위는 부동소수점으로 지정한 초예요. UDP 패킷에도 쓸 수 있어요.
- `[ip,port]=pnet(con,'gethost')`: 연결/소켓과 (가장 최근에) 연관된 원격 호스트의 ip 번호와 port 번호를 반환해요. 'tcplisten' 뒤에는 클라이언트 ip와 port 번호를, 'tcpconnect' 뒤에는 연결한 ip와 port를 얻을 수 있어요. UDP 소켓에서는 'readpacket', 'writepacket'(연결되지 않은 경우), 'udpconnect'의 가장 최근 연산에 대한 원격 ip와 port를 줘요.
- `pnet(con,'close')`: tcpconnection, tcpsocket, udpsocket을 닫아요. 원격 호스트 쪽에서 연결이 끊긴 것으로 감지돼도, 소켓이나 연결 사용을 마친 뒤에는 이 명령을 호출해야 해요. 원문은 "comand", "even, if"라고 적어요.
[역주] command의 오타와 쉼표 위치 오류예요. UDP 소켓에도 써요.
- `pnet('closeall')`: 이 matlab 세션에서 쓰는 모든 pnet 연결/소켓을 닫아요.

## UDP 패킷

PNET으로 UDP 패킷을 보내고 받을 수 있어요. TCP 연결과 같은 읽기/쓰기 명령을 쓸 수 있지만, 연산은 항상 비차단이고 데이터는 메모리 읽기/쓰기 버퍼에 저장돼요. 원문은 "alway"라고 적어요.
[역주] always의 오타예요. pnet(sock,'writepacket'...)으로 쓰기 버퍼에 만든 UDP 패킷을 보낼 수 있고, pnet(sock,'readpacket')으로 새 패킷을 받은 뒤 읽기 명령으로 내용을 읽을 수 있어요. 원문은 "recived"라고 적어요.
[역주] received의 오타예요. 한계는 네트워크가 전송할 수 있는 UDP 패킷 크기이며, 약 65500바이트가 최대예요. 원문은 "transmitt"이라고 적어요.
[역주] transmit의 오타예요.

- `sock=pnet('udpsocket',port);`: UDP 소켓을 만들고 UDP port에 바인딩해요. 이 소켓으로 이 UDP port를 목적지로 하는 UDP 패킷을 받고, 이 소켓을 출발 주소로 UDP 패킷을 보낼 수 있어요. 원문은 "recive", "destinated", "sockat", "adress", "Retruns"라고 적어요.
[역주] receive, destined, socket, address, Returns의 오타예요. 실패하면 -1, 성공하면 0 이상의 핸들러를 반환해요. 이 소켓 쓰기 버퍼에 나중에 'writepacket' 명령으로 보낼 UDP 패킷을 만들 수 있어요.
- `pnet(sock,'udpconnect','hostname',port);`: 목적지 호스트와 port를 UDP 소켓에 연결해 'writepacket' 명령에 'hostname'과 port 인자를 주지 않게 해요.
- `pnet(sock,'writepacket' [,'hostname',port]);`: 소켓 쓰기 버퍼 내용을 UDP 패킷으로 보내요. UDP 소켓이 연결되지 않았으면 'hostname'과 port를 줘야 하고, 연결됐으면 인자는 무시해요. 원문은 "is ignored"라고 적어요.
[역주] are ignored가 문법상 맞아요.
- `size=pnet(sock,'readpacket'[,maxsize][,'noblock']);`: UDP 소켓 "sock"에서 다음 들어오는 UDP 패킷을 읽어요. 'noblock'을 주지 않으면 readtimeout이나 다음 UDP 패킷을 받을 때까지 막혀요. 선택 인자 "maxsize"는 패킷 크기를 제한해요. 패킷은 소켓 읽기 버퍼에 저장되고 TCP 연결과 같은 명령으로 버퍼에서 읽을 수 있어요. 원문은 "readed", "reciving"이라고 적어요.
[역주] read, receiving의 오표기예요. 새 패킷을 받으면 지난 패킷의 쓰지 않은 옛 데이터는 버려요.

## 일반 대안 구문

```matlab
pnet 1 write Hello_World
```

이는 `pnet(1,'write','Hello_World')`와 같아요. 연결 핸들러와 port 번호 같은 숫자는 대부분 문자열로 지정할 수 있어요. 이 구문은 일반적으로 모든 호출 변형에서 동작해야 하고, matlab 프롬프트에서 tcp 연결과 udp 패킷을 대화식으로 실험할 때 쓰기 쉽고 유용해요. 원문은 "generaly", "usefull"이라고 적어요.
[역주] generally, useful의 오타예요.

같이 보기: PNET_REMOTE, PNET_PUTVAR, PNET_GETVAR, WEBGET_DEMO, POPMAIL_DEMO, UDP_PLOTTER_DEMO, UDP_SEND_DEMO, WEBSERVER_DEMO. 원문은 "SE ALSO"라고 적어요.
[역주] SEE ALSO의 오타예요.
