# pnet_remote — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/pnet_remote
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [pnet_remote — 원격 MATLAB 식 평가·제어](../../docs/PsychHardware/pnet_remote.md)

---

##### > Psychtoolbox > PsychHardware > iViewXToolbox > tcp_udp_ip

`PNET_REMOTE` — 원격 호스트에서 `PNET`을 통해 MATLAB 식(expression)을 평가합니다.

버전: `tcp/udp/ip` 툴박스에 2002-02-13 최초 포함
`(C) 2002 Peter Rydesaeter, GNU Public License`

이 함수는 `PNET`을 사용하여 현재 호스트나 다른 호스트에 있는 다른 MATLAB 세션을 비차단 방식으로 원격 제어합니다. 이 함수는 서로 다른 클라이언트 및 서버 호출을 동일한 함수 안에 구현하고 있습니다. 서버 MATLAB 세션을 `"PNET_REMOTE SERVER ..."`로 서버 모드로 설정하면, 다른 호스트와 MATLAB 세션에서 `"PNET_REMOTE con EVAL ..."`으로 접속하거나 `PUT`, `GET` 옵션으로 데이터를 교환할 수 있습니다. 이 원격 제어 패키지는 TCP/IP 연결 위에서 자체(비표준) 프로토콜을 사용합니다.

아래 구문 설명에서 선택적 매개변수는 `[ ]`로 묶여 있습니다.

## 구문 (SYNTAX)

### `server`

```matlab
pnet_remote('server',[ port ])
```

지정한 포트(기본값 `5678`)에서 연결을 수신 대기하기 시작하고 원격 호스트에서 전송된 `EVAL`, `PUT`, `GET` 등의 명령을 처리합니다. 연결을 기다렸다가 연결이 닫힐 때까지 요청을 처리하며, 그 뒤 다시 새 연결을 기다려 처리합니다.

### `serverat`

```matlab
pnet_remote(con,'serverat')
```

앞선 명령과 유사하지만 이미 수립된 연결 위에서 원격 호스트가 연결을 닫을 때까지 요청을 처리합니다. 이후에는 `CON`을 닫아 주어야 합니다.

### `connect`

```matlab
con=pnet_remote('connect',['host',[ port ] ])
```

지정한 `HOST`와 `PORT`에 있는 `"PNET_REMOTE SERVER"`에 접속하여 연결 핸들러를 반환합니다. `host`의 기본값은 `'localhost'`이고 `port`의 기본값은 `5678`입니다. 연결은 `PNET('TCPCONNECT', ...)`로 수립할 수도 있습니다.

### `close`

```matlab
pnet_remote(con,'close')
```

원격 호스트로 종료 명령을 보내고 연결을 닫습니다. `PNET(con,'CLOSE')`도 종료 명령을 보내지는 않지만 동작합니다.

### `close` (`CLOSEALL`)

```matlab
pnet_remote(con,'close')
```

`PNET('CLOSEALL')`과 완전히 동일합니다.

### `eval`

```matlab
pnet_remote(con,'eval','expression')
```

원격 호스트에서 식을 비차단 방식으로 평가합니다. 식은 호출자의 네임스페이스에서 평가됩니다. 식은 `EVALIN`으로 평가되는 일반 MATLAB 식입니다. 이 명령은 비차단(NONBLOCKING)이며, 평가 상태는 `PNET_REMOTE(con,'STATUS')`로 확인할 수 있습니다.

### `status`

```matlab
stat=pnet_remote(con,'status')
```

원격 호스트/세션의 평가 상태를 반환합니다. 반환 값은 평가 상태에 따라 `'busy'`, `'error'` 또는 `'ready'` 문자열입니다. 평가 진행 중에는 `'busy'`가 반환되며, 이후 `EVALIN`의 성공 여부에 따라 `'error'` 또는 `'ready'`가 반환됩니다.

### `PUT`

```matlab
pnet_remote(con,'PUT','name1',expr1, 'name2',expr2.....)
```

원격 호스트의 평가 작업 공간(workspace)으로 변수를 업로드합니다. `'NAME'`과 `EXPR` 쌍의 목록으로 지정하며, 여기서 `'NAME'`은 원격 작업 공간에서 업로드된 변수가 가질 새 이름이고 `EXPR`은 로컬 변수 또는 식입니다.

### `GET`

```matlab
[var1,var2,...]=pnet_remote(con,'GET','name1','name2'....)
```

원격 작업 공간에서 지정한 변수를 가져옵니다. 실제로 `'name..'`에는 원격으로 평가되는 임의의 식을 지정할 수 있지만, 이 명령은 원격 평가된 식/변수의 결과를 수신할 때까지 차단(block)됩니다.

### `PUTSCRIPT`

```matlab
pnet_remote(con,'PUTSCRIPT','scriptname1','scriptname2',....)
```

로컬 스크립트를 원격 호스트로 업로드합니다. 스크립트는 원격 호스트의 검색 경로에 있는 `PNET_PUTSCRIPTS`라는 디렉터리에 저장됩니다. `'scriptname...'`은 호출 시 사용되는 이름입니다. 스크립트의 전체 경로와 확장자를 찾는 데 `WHICH`가 사용됩니다. 원격 호스트의 플랫폼/OS가 다른 경우 MEX 파일의 전체 확장자를 반드시 지정해야 합니다.

### `BREAK`

```matlab
pnet_remote(con,'BREAK')
```

원격 호스트에서 실행 중인 스크립트에 중단(`break`) 명령을 보냅니다. 이 중단 명령은 원격 호스트가 `PNET_REMOTE('GET_BREAK')`를 반복적으로 호출하는 경우에만 감지되며, 감지 시 원격 스크립트에 오류를 발생시킵니다.

### `GET_BREAK`

```matlab
pnet_remote('GET_BREAK')
```

원격 호스트의 스크립트 내에서 반복적으로 호출하기 위해 사용됩니다. `BREAK`를 수신하거나 연결이 끊어지면 실행 중인 스크립트를 중단시키는 오류가 발생합니다.

## 일반 대체 구문 (General alternative syntax(es))

```matlab
pnet_remote server port
```

이는 함수 형식 `PNET_REMOTE('SERVER',port)`와 동일합니다. 연결 핸들러나 포트 번호 같은 숫자는 대부분의 경우 문자열로 지정할 수 있습니다. 이 구문은 일반적으로 모든 변형 호출에서 동작합니다.

```matlab
con_array=[con1 con2 con3 .....]
pnet_remote(con_array,.........)
```

연결 핸들러를 연결 배열로 지정할 수 있으며, 이 경우 모든 연결에 대해 동일한 연산이 수행됩니다. 이 구문은 반환 값이 없는 모든 변형 호출에서 일반적으로 동작합니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/iViewXToolbox/tcp_udp_ip/pnet_remote.m`
