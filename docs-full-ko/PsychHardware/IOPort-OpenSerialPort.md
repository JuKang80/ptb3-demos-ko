# IOPort('OpenSerialPort') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/IOPort-OpenSerialPort
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [IOPort('OpenSerialPort') — 시리얼 포트 열기](../../docs/PsychHardware/IOPort-OpenSerialPort.md)

---

##### Psychtoolbox > IOPort.{mex*} 하위 함수

```matlab
[handle, errmsg] = IOPort('OpenSerialPort', port [, configString]);
```

시리얼 포트 장치를 열고 해당 장치에 대한 `handle`을 반환합니다.

포트를 열 수 없는 경우 이 함수는 오류와 함께 실행을 중단합니다. 단, verbosity 수준이 `0`으로 설정되어 있으면 조용히 실패하며, 호출한 스크립트에 실패를 알리기 위해 유효하지 않은(음수) `handle`을 반환합니다. 선택적 반환 인자인 `errmsg`는 성공 시 빈 문자열을 담고, 실패 시 설명이 포함된 오류 메시지 문자열을 담습니다.

`port`는 보통 열려는 시리얼 포트 장치를 지정하는 이름 문자열입니다. MS-Windows에서는 예를 들어 `'COM1'`이나 `'COM2'` 등이 될 수 있습니다. Apple OS/X에서는 BSD 장치 파일 경로이며, 예를 들어 고유 ID가 `FT3Z95V5`인 Serial-over-USB 장치라면 `'/dev/cu.usbserial-FT3Z95V5'`가 됩니다. GNU/Linux에서는 첫 번째 실제 시리얼 포트의 경우 `'/dev/ttyS0'`, 첫 번째 Serial-over-USB 장치의 경우 `'/dev/ttyUSB0'` 등이 될 수 있습니다.

선택적 문자열 `configString`은 공백 등 구분자로 구분된 `paramName=paramValue` 쌍의 토큰들로 구성된 문자열입니다. 이를 통해 특정 시리얼 포트 매개변수 `paramName`에 특정 값 `paramValue`를 지정할 수 있습니다. 모든 매개변수가 모든 운영체제에서 지원되는 것은 아니며, 모든 설정에는 합리적인 기본값이 있습니다. 특정 운영체제에서 알지 못하는 설정은 무시됩니다.

설정 문자열의 철자는 매우 꼼꼼하게 확인해야 합니다. `IOPort`는 철자가 틀린 매개변수 이름이나 값을 경고 없이 조용히 지나치는 경향이 있기 때문입니다. 특히 등호(`=`) 양옆에 공백을 넣지 말고 대소문자 구분에도 주의하십시오.

다음은 (지원될 수 있는) 매개변수와 기본값 목록입니다.

- `Lenient` — 이 키워드가 포함되어 있으면 드라이버가 특정 오류 상황에서 중단하지 않고 계속 진행합니다. 가상 COM 포트나 기타 비표준 설정 같은 특수한 경우에 때때로 필요합니다.
- `BaudRate=9600` — 연결의 보드 전송 속도(baud transmission rate)입니다. 표준 보드레이트에는 `110`, `300`, `600`, `1200`, `2400`, `4800`, `9600`, `14400`, `19200`, `38400`, `57600`, `115200`, `128000`, `256000` bits per second가 포함됩니다. 모든 운영체제와 드라이버가 모든 값을 지원하는 것은 아닐 수 있습니다.
- `Parity=None` — 패리티 검사(parity checking) 유형입니다. `None`, `Even`, `Odd` 중 하나를 지정합니다.
- `DataBits=8` — 패킷당 데이터 비트 수입니다. `5`, `6`, `7` 또는 `8`을 지정하며, Windows에서는 `16`도 가능합니다.
- `StopBits=1` — 패킷당 스톱 비트(stop bit) 수입니다. `1` 또는 `2`를 지정합니다.
- `FlowControl=None` — 흐름 제어(flow control) 유형입니다. `None`, `Hardware`(RTS/CTS 회선), `Software`(XON/XOFF 문자) 중 하나를 지정합니다.
- `ReceiverEnable=1` — `0`이 아닌 값으로 설정하면 시리얼 수신기(receiver)를 활성화하고, `0`으로 설정하면 수신기를 비활성화합니다. 이 설정은 모든 운영체제와 하드웨어에서 지원되지 않을 수 있으며, 지원되지 않는 경우에는 이 설정과 무관하게 수신기가 항상 활성화됩니다. MS-Windows에서는 이 설정을 전혀 사용할 수 없습니다.
- `Terminator=os default` — 종결자(terminator) 유형으로, ASCII 문자 값으로 지정합니다(예: `char(13)` 즉 CR은 `13`, LF는 `10`). 현재는 비동기 읽기 모드(아래 `StartBackgroundRead` 참고)에서 `ReadFilterFlags`에 값 `4`가 포함된 경우, 또는 OS/X와 Linux의 `Cooked` 처리 모드에서 줄 구분자(line delimiter)로만 사용됩니다. `-1`로 설정하면 줄 종결자 비활성화를 시도합니다.
- `DTR=os default` — `'Data Terminal Ready'` 핀 설정입니다. `0` 또는 `1`을 지정합니다.
- `RTS=os default` — `'Request To Send'` 핀 설정입니다. `0` 또는 `1`을 지정합니다.
- `BreakBehaviour=Ignore` — 회선에서 `'Break Condition'`이 감지되었을 때의 동작입니다. `Ignore`, `Flush`, `Zero` 중 하나를 지정합니다. Windows에서는 `'Ignore'`만 허용됩니다.
- `OutputBufferSize=4096` — 출력 버퍼 크기(바이트 단위)입니다.
- `InputBufferSize=4096` — 입력 버퍼 크기(바이트 단위)입니다. 한 번의 읽기 명령으로 이 크기보다 많은 양을 읽을 수 없습니다.
- `HardwareBufferSizes=input,output` — 하드웨어 드라이버 내부 입력 및 출력 버퍼의 크기를 바이트 단위로 설정합니다. 예를 들어 `HardwareBufferSizes=32768,8192`는 입력 버퍼를 `32768`바이트, 출력 버퍼를 `8192`바이트로 설정합니다. 이 기능은 현재 Windows에서만 지원되며 다른 시스템에서는 무시됩니다. 이는 드라이버에 전달하는 정중한 힌트(polite hint)일 뿐이며, 시리얼 포트 드라이버는 이 요청을 무시하고 적절하다고 판단하는 임의의 버퍼 크기나 버퍼링 전략을 선택할 수 있습니다. 기본적으로 `IOPort`는 이 매개변수를 설정하지 않으며, 하드웨어 드라이버는 내장된 합리적인 기본 설정을 사용합니다.

다음의 타임아웃(timeout) 값들은 바이트 간 타임아웃(inter-byte timeout)입니다. 즉, 단일 바이트를 수신하거나 송신하는 데 허용되는 최대 시간을 지정합니다. 연속된 두 바이트의 송신/수신 사이에 그보다 긴 시간이 경과하거나, 전체 소요 시간이 `바이트 수 × 바이트 간 타임아웃 값`을 초과하면 타임아웃이 발생합니다. 값을 `0`으로 설정하면 타임아웃을 사용하지 않으며, 이 경우 블로킹 읽기 또는 쓰기가 영원히 대기할 수 있습니다. 타임아웃이 발생하면 읽기 또는 쓰기 작업이 중단됩니다.

타임아웃 설정의 분해능(granularity)은 OS/X와 Linux에서 `100` ms, Windows에서 `1` ms이며, 모든 값은 해당 분해능에 가장 가까운 값으로 반올림됩니다. 최소 타임아웃은 OS/X와 Linux에서 `100` ms, Windows에서 약 `6` ms입니다.

- `SendTimeout=1.0` — 바이트 간 송신 타임아웃(초 단위)입니다. Windows에서만 사용됩니다.
- `ReceiveTimeout=1.0` — 바이트 간 수신 타임아웃(초 단위)입니다.
- `ReceiveLatency` — 새로 들어온 입력 바이트를 처리하는 지연 시간(초 단위)입니다. OS/X와 Linux의 일부 장치에서만 사용됩니다.
- `PollLatency=0.0005` (Windows에서는 `0.001`) — 일부 `'Read'` 작업의 폴링(polling)에서 폴링 간격 지연 시간(초 단위)입니다.
- `ProcessingMode=Raw` — 입출력 처리 모드입니다. `Raw` 또는 `Cooked`를 지정합니다. Windows에서는 `Raw`(바이너리) 모드만 지원됩니다.
- `DontFlushOnWrite=0` — 장치를 닫을 때나 블로킹 쓰기 도중에 시리얼 포트 쓰기 버퍼를 비우지(flush) 않도록 합니다. 결함이 있는 시리얼 포트 드라이버를 우회하기 위해 `1`로 설정할 수 있지만, 시리얼 포트와 상호작용하는 모든 종류의 타이밍 민감 알고리즘을 방해할 수 있습니다! 자신이 무엇을 하고 있는지 정확히 알고 있을 때만 사용하십시오!
- `StartBackgroundRead=readGranularity` — 포트에서 비동기 백그라운드 읽기 작업을 활성화합니다. 병렬 백그라운드 스레드가 시작되어 `PollLatency`초마다 포트를 폴링하면서 최소 `readGranularity`바이트의 데이터가 도착했는지 확인하고 `readGranularity`바이트 단위로 데이터를 가져옵니다. 이 기능이 동작하려면 `InputBufferSize`가 `readGranularity`의 정수배여야 합니다. 이후 `IOPort('Read')` 명령을 호출하면 한 번 호출당 최대 `readGranularity`바이트 단위로 `InputBuffer`에서 수집된 데이터를 꺼내옵니다. 이 기능은 일정한 속도로 데이터를 스트리밍하는 장치로부터 백그라운드에서 데이터를 수집할 때 유용합니다. 백그라운드 읽기를 설정해 두면 병렬 스레드가 백그라운드에서 모든 데이터 수집을 처리하고, 세션이 끝난 뒤 `IOPort('Read')`를 연속 호출해 데이터를 수거할 수 있습니다. 이렇게 하면 데이터 수집 코드로 메인 실험 스크립트가 복잡해지지 않습니다.
- `BlockingBackgroundRead=0` — `1`로 설정하면 폴링 읽기 대신 블로킹 백그라운드 읽기를 수행합니다.
- `StopBackgroundRead` — 실행 중인 백그라운드 읽기 작업을 중지하고 대기 중인 모든 데이터를 버립니다.
- `ReadFilterFlags=0` — 읽어들인 입력 데이터에 특정 후처리(post-processing) 작업을 지정하는 특수 플래그입니다.
  - 값 `1`로 설정하면 CMU 또는 PST 반응 버튼 박스(response button box)에서 들어오는 시리얼 입력 데이터에 대한 특수 필터링을 활성화합니다. 중복 수신된 데이터 바이트는 버려지고, 직전 바이트와 다른 바이트만 저장됩니다. 읽어들인 모든 데이터에는 총 읽은 바이트 수의 4바이트 32비트 카운트와 마이크로초 단위의 샘플링 간격(sampling delta) 4바이트 카운트가 덧붙여집니다. CMU나 PST 버튼 박스 또는 호환 장치에서 최상의 결과를 얻으려면 `readGranularity=9`로 설정해야 합니다.
  - 값 `2`로 설정하면 입력 스트림에서 CR 및 LF 문자 코드(`10`과 `13`)를 걸러냅니다.
  - 값 `4`로 설정하면 비동기 읽기를 위한 간단한 줄 버퍼링(line-buffering)을 수행합니다. 반복당 최대 `readGranularity`바이트까지, 또는 `Terminator` 문자를 만날 때까지(둘 중 먼저 도달하는 쪽까지) 읽습니다. 어느 경우든 전체 `readGranularity`바이트 길이가 되도록 `0`으로 채워 넣습니다(zero-pad). 이 줄 버퍼링 모드에서의 읽기 타임스탬프는 줄의 마지막 바이트가 아니라 **첫 번째 바이트**의 수신 시점에 해당합니다!

### 관련 항목 (See also)

`CloseAll`
