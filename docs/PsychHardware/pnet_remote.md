# pnet_remote — 원격 MATLAB 식 평가·제어

> 📘 원문 번역본: [pnet_remote — 원문 충실 번역](../../docs-full-ko/PsychHardware/pnet_remote.md)

- 원문: https://psychtoolbox.org/docs/pnet_remote
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문 전부 포함)

PNET_REMOTE는 원격 호스트 PNET에서 matlab 식을 평가해요. 버전은 tcp/udp/ip 툴박스에 처음 포함된 2002-02-13이며, (C) 2002 Peter Rydesaeter, GNU Public License예요. 원문은 "First includes"라고 적어요.
[역주] First included의 오표기로 보여요.

이 함수는 PNET을 이용해 이 호스트나 다른 호스트의 다른 matlab 세션을 비차단으로 원격 제어해요. 원문은 "controll"이라고 적어요.
[역주] control의 오타예요. 서로 다른 클라이언트와 서버 호출을 같은 함수에 구현해요. 서버 matlab 세션을 "PNET_REMOTE SERVER ..."로 서버 모드에 두면, 다른 호스트와 matlab 세션에서 "PNET_REMOTE con EVAL ..."로 연결하거나 PUT·GET 옵션으로 데이터를 교환할 수 있어요. 이 원격 제어 패키지는 TCP/IP 연결 위에 자체(비표준) 프로토콜을 써요. 아래 구문 설명에서 선택 인자는 [ ]로 감쌌어요. 원문은 "follwing"이라고 적어요.
[역주] following의 오타예요.

## 구문

- `pnet_remote('server',[ port ])`: 지정한 port(기본값 5678)에서 연결을 듣기 시작하고, 원격 호스트가 보내는 EVAL, PUT, GET 등의 명령을 처리하기 시작해요. 원문은 "serv", "remotehost"라고 적어요.
[역주] serve의 오표기와 띄어쓰기 누락이에요. 연결을 듣고, 닫힐 때까지 처리한 뒤, 처리할 새 연결을 다시 들어요.
- `pnet_remote(con,'serverat')`: 앞과 같지만 이미 성립한 연결에서 원격 호스트가 닫을 때까지 처리하기 시작해요. 원문은 "estabished"라고 적어요.
[역주] established의 오타예요. CON은 나중에 닫아야 해요.
- `con=pnet_remote('connect',['host',[ port ] ])`: 지정한 HOST와 PORT의 "PNET_REMOTE SERVER"에 연결하고 연결 핸들러를 반환해요. host 기본값은 'localhost', port 기본값은 5678이에요. 원문은 "an also"라고 적어요.
[역주] can also의 오표기로 보여요. PNET('TCPCONNECT',...)로도 연결할 수 있어요.
- `pnet_remote(con,'close')`: 원격 호스트에 close 명령을 보내고 연결을 닫아요. PNET(con,'CLOSE')도 close 명령을 보내지 않더라도 동작해야 해요.
- `pnet_remote(con,'close')`: 원문은 같은 구문을 다시 적고 "Exactly the same as PNET('CLOSEALL')"이라고 설명해요.
[역주] 앞 항목과 구문이 겹쳐, 원래 의도한 구문이 무엇인지는 미확인이에요.
- `pnet_remote(con,'eval','expression')`: 원격 호스트에서 식을 비차단으로 평가해요. 식은 호출자 네임스페이스에서 평가돼요. 식은 EVALIN으로 평가하는 일반 matlab 식이에요. 원문은 "evaualted"라고 적어요.
[역주] evaluated의 오타예요. 이 명령은 비차단이며 평가 상태는 PNET_REMOTE(con,'STATUS')로 감지할 수 있어요.
- `stat=pnet_remote(con,'status')`: 원격 호스트/세션의 평가 상태를 반환해요. 반환값은 평가 상태에 따라 'busy', 'error', 'ready' 중 하나를 담은 문자열이에요. 평가 중에는 'busy'를 반환하고, 그 뒤 EVALIN 성공 여부에 따라 'error'나 'ready'를 반환해요. 원문은 "returened", "succeded"라고 적어요.
[역주] returned, succeeded의 오타예요.
- `pnet_remote(con,'PUT','name1',expr1, 'name2',expr2.....)`: 원격 호스트 평가 작업 공간에 변수를 올려요. 'NAME'과 EXPR 쌍 목록으로 지정하며, 'NAME'은 원격 작업 공간에 올린 변수의 새 이름이고 EXPR은 로컬 변수나 식이에요. 원문은 "variabel"이라고 적어요.
[역주] variable의 오타예요.
- `[var1,var2,...]=pnet_remote(con,'GET','name1','name2'....)`: 원격 작업 공간에서 지정한 변수를 가져와요. 실제로 'name..'은 원격 평가되는 어떤 식이든 될 수 있지만, 이 명령은 원격 평가된 식/변수 결과를 받을 때까지 막혀요. 원문은 "recived"라고 적어요.
[역주] received의 오타예요.
- `pnet_remote(con,'PUTSCRIPT','scriptname1','scriptname2',....)`: 로컬 스크립트를 원격 호스트에 올려요. 스크립트는 원격 호스트 검색 경로의 PNET_PUTSCRIPTS라는 디렉터리에 놓여요. 'scriptname...'은 호출에 쓰는 이름이에요. WHICH로 스크립트의 전체 경로와 확장자를 감지해요. 원문은 "extention"이라고 적어요.
[역주] extension의 오타예요. 원격 호스트 플랫폼/OS가 다르면 MEX 파일의 전체 확장자를 지정해야 해요.
- `pnet_remote(con,'BREAK')`: 원격 호스트에서 실행 중인 스크립트에 break 명령을 보내요. 원문은 "comand"라고 적어요.
[역주] command의 오타예요. 이 break 명령은 원격 호스트가 PNET_REMOTE('GET_BREAK')를 반복 호출할 때만 감지할 수 있고, 그러면 원격 스크립트에서 오류가 생겨요.
- `pnet_remote('GET_BREAK')`: 원격 호스트 스크립트에서 반복 호출하도록 만든 거예요. BREAK를 받거나 연결이 끊기면 실행 중인 스크립트를 중단하는 오류가 생겨요. 원문은 "disconected"라고 적어요.
[역주] disconnected의 오타예요.

## 일반 대안 구문

```matlab
pnet_remote server port
```

이는 함수형 PNET_REMOTE('SERVER',port)와 같아요. 연결 핸들러와 port 번호 같은 숫자는 대부분 문자열로 지정할 수 있어요. 이 구문은 일반적으로 모든 호출 변형에서 동작해야 해요.

```matlab
con_array=[con1 con2 con3 .....]
pnet_remote(con_array,.........)
```

연결 핸들러를 연결 배열로 지정하면 같은 연산을 모든 연결에 수행해요. 이 구문은 아무것도 반환하지 않는 모든 호출 변형에서 일반적으로 동작해야 해요. 원문은 "conection"이라고 적어요.
[역주] connection의 오타예요.
