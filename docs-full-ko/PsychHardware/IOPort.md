# IOPort — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/IOPort
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [IOPort — 범용 포트 입출력 드라이버 개요](../../docs/PsychHardware/IOPort.md)

---

##### Psychtoolbox > IOPort

`IOPort` — 범용 포트 입출력(I/O)을 위한 Psychtoolbox 드라이버:

### 일반 정보

```matlab
version = IOPort('Version');
oldlevel = IOPort('Verbosity' [,level]);
```

### 모든 입출력 포트 유형에 공통인 일반 명령

```matlab
IOPort('Close', handle);
IOPort('CloseAll');
[nwritten, when, errmsg, prewritetime, postwritetime, lastchecktime] = IOPort('Write', handle, data [, blocking=1]);
IOPort('Flush', handle);
[data, when, errmsg] = IOPort('Read', handle [, blocking=0] [, amount]);
navailable = IOPort('BytesAvailable', handle);
IOPort('Purge', handle);
```

### 시리얼 포트 전용 명령

```matlab
[handle, errmsg] = IOPort('OpenSerialPort', port [, configString]);
IOPort('ConfigureSerialPort', handle, configString);
```

`IOPort`는 시리얼 포트(또는 Serial-over-USB 같은 에뮬레이션 시리얼 포트), 패럴렐 포트(parallel port), 네트워크 포트, 특수 디지털 I/O 박스 등 입출력 하드웨어를 정밀하게 제어하기 위한 MEX 파일입니다.

### 목표 (Goal)

`IOPort`는 이러한 장치들에 대해 통합된 크로스 플랫폼 인터페이스를 제공하며, 장치마다 구현 방식은 다르더라도 공통적으로 쓰이는 기능들을 하나의 MEX 파일 안에 묶어 제공하는 것을 목표로 합니다. 예를 들어 트리거 신호 전송을 생각해 볼 수 있습니다. 트리거 신호를 보내는 절차 자체는 언제나 같습니다. 코드는 트리거 신호를 가능한 한 최소 지연으로 즉시 보내거나, 예약된 시점에 보내거나, 자극 제시 시점(stimulus onset) 같은 특정 이벤트에 반응해 자동으로 보내고자 합니다. 그러나 실제로 트리거를 전송하는 메커니즘은 장치마다 다릅니다. `IOPort`는 이런 상황에 통합 인터페이스를 제공함으로써, 사용자가 코드를 한 번만 작성하면 서로 다른 장치가 트리거 신호를 보내는 세부적인 차이는 `IOPort`가 대신 처리하도록 합니다.

지금까지는 이론적인 설계 목표입니다. 현재 `IOPort` 구현은 컴퓨터의 시리얼 포트 접근에 대한 통합 지원만 제공합니다. 그 밖의 모든 기능과 장치 클래스는 향후 드라이버 릴리스에서 추가될 예정입니다.

### 사용법 (Usage)

`IOPort`에는 많은 하위 함수가 있습니다. 전체 목록을 보려면 다음과 같이 `IOPort`를 입력하십시오.

```matlab
IOPort
```

특정 `IOPort` 하위 함수에 대한 설명을 보려면 이름 뒤에 물음표 `?`를 붙이면 됩니다. 예를 들어 `'OpenSerialPort'`의 도움말을 보려면 서로 동일한 아래 두 형식 중 하나를 실행하십시오.

```matlab
IOPort('OpenSerialPort?')
IOPort OpenSerialPort?
```
