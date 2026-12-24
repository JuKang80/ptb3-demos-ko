# IOPort('OpenSerialPort') — 시리얼 포트 열기

- 원문: https://psychtoolbox.org/docs/IOPort-OpenSerialPort
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
[handle, errmsg] = IOPort('OpenSerialPort', port [, configString]);
```

시리얼 포트 장치를 열고 그 핸들을 반환해요. 포트를 열 수 없으면 오류로 중단되지만, verbosity 수준이 0이면 조용히 실패하고 음수인 무효 핸들을 반환해요. 선택 반환값 errmsg는 성공 시 빈 문자열, 실패 시 설명 문자열이에요.

port는 보통 장치 이름 문자열이에요. Windows에서는 'COM1' 같은 이름, macOS에서는 '/dev/cu.usbserial-FT3Z95V5' 같은 BSD 장치 파일 경로, Linux에서는 '/dev/ttyS0'나 '/dev/ttyUSB0' 같은 경로를 예로 들어요.

선택 문자열 configString은 공백 같은 구분자로 나눈 paramName=paramValue 쌍이에요. 모든 파라미터가 모든 운영체제에서 지원되지는 않고, 모르는 설정은 무시돼요. 철자를 틀리면 IOPort가 조용히 넘어가는 경향이 있으니 등호 주변에 공백을 넣지 말고 대소문자를 정확히 맞춰야 해요.

## 주요 파라미터와 기본값

- Lenient: 이 키워드가 있으면 일부 오류 조건에서도 중단하지 않고 계속해요
- BaudRate=9600: 표준 값으로 110부터 256000까지 예시해요
- Parity=None: None, Even, Odd
- DataBits=8: 5, 6, 7, 8, Windows에서는 16도 가능
- StopBits=1: 1 또는 2
- FlowControl=None: None, Hardware(RTS/CTS), Software(XON/XOFF)
- ReceiverEnable=1: 0이면 수신 비활성화. Windows에서는 쓸 수 없어요
- Terminator=운영체제 기본값: ASCII 값으로 지정하며, -1이면 비활성화를 시도해요
- DTR, RTS: 운영체제 기본값, 0 또는 1
- BreakBehaviour=Ignore: Ignore, Flush, Zero. Windows에서는 Ignore만 허용돼요
- OutputBufferSize=4096, InputBufferSize=4096: 바이트 단위. 한 번의 읽기 명령으로 입력 버퍼보다 많이 읽을 수 없어요
- HardwareBufferSizes=input,output: Windows에서만 지원되고 드라이버가 무시할 수도 있는 힌트예요
- SendTimeout=1.0(Windows 전용), ReceiveTimeout=1.0: 바이트 간 타임아웃(초). 0이면 타임아웃을 쓰지 않아 블로킹 읽기·쓰기가 끝나지 않을 수 있어요. 설정 단위는 macOS·Linux 100ms, Windows 1ms이고 최소 타임아웃은 macOS·Linux 100ms, Windows 약 6ms예요
- ReceiveLatency: macOS·Linux 일부 장치 전용이라 기본값은 미확인이에요
- PollLatency=0.0005(Windows 0.001): 일부 Read 폴링 간격(초)
- ProcessingMode=Raw: Raw 또는 Cooked. Windows는 Raw만 지원해요
- DontFlushOnWrite=0: 1로 두면 타이밍 민감 알고리즘이 깨질 수 있어요
- StartBackgroundRead=readGranularity: 비동기 배경 읽기를 켜요. InputBufferSize가 readGranularity의 정수배여야 해요
- BlockingBackgroundRead=0, StopBackgroundRead: 배경 읽기 방식과 중지
- ReadFilterFlags=0: 1은 CMU/PST 응답 박스 필터(readGranularity=9 권장), 2는 CR·LF(10·13) 제거, 4는 비동기 읽기 줄 버퍼링이에요. 줄 버퍼링 모드 타임스탬프는 줄의 첫 바이트 수신 시점이에요

## 같이 보기
CloseAll
