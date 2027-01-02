# NetStation — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/NetStation
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [NetStation — EGI NetStation EEG 기록 시스템 제어](../../docs/PsychHardware/NetStation.md)

---

##### > Psychtoolbox > PsychHardware

`NetStation` — TCP/IP 네트워크 연결을 통해 EGI/`NetStation` EEG 기록 시스템을 기본 제어합니다. (참고: https://www.egi.com)

이 함수는 2006~2008년에 Gergely Csibra가 개발하여 Psychtoolbox에 기여했습니다. 코드는 2005년 Rick Gilmore의 루틴을 기반으로 작성되었습니다. 감사드립니다! 2008년 Zhao Fan이 PC(및 Intel 아키텍처 기반 Mac)에 맞게 코드를 이식했습니다.

### 일반 구문 (General syntax)

```matlab
[status, errormsg] = NetStation('command', ...)
```

`status == 0`이면 명령이 성공적으로 실행된 것이며, 그렇지 않으면 문자열 `errormsg`에서 오류 메시지를 확인하십시오.

### 명령 (Commands)

#### `NetStation('Connect', host [, port])`

`NetStation` 호스트 컴퓨터와 TCP/IP 연결을 수립합니다.

- `host`: 문자열 형식의 호스트 이름입니다 (예: `'anything.com'` 또는 `'187.14.176.12'`).
- `port`: 사용할 이더넷 포트입니다. 기본값은 `55513`입니다.

#### `NetStation('Disconnect')`

`NetStation` 호스트와의 연결을 끊습니다.

#### `NetStation('Synchronize' [, SynchLimit])`

연결된 호스트와 동기화합니다. `SynchLimit`으로 최대 허용 시간 차이를 **밀리초(MILLISECONDS)** 단위로 지정할 수 있습니다. 기본값은 `2.5` ms입니다.

#### `NetStation('GetNTPSynchronize', ntpserver)`

EGI N-type 동기화(`eci_NTPClockSynch` 방식)를 사용하여 앰프(amp)에 내장된 NTP 서버와 동기화합니다. 현재까지는 Linux 환경의 Psychtoolbox와 `NetStation` 5.3 및 400 시리즈 앰프 조합에서만 테스트되었습니다! `ntpserver`는 앰프의 IP 주소입니다 (예: `'10.10.10.51'`).

NTP 동기화는 300 시리즈 앰프(`NetStation` PC를 NTP 서버로 사용)나 다른 `NetStation` 버전 및 운영체제에서도 동작할 가능성이 있습니다. 다른 버전에서 테스트해 볼 수 있다면 Psychtoolbox 메일링 리스트에 결과를 보고해 주십시오 (EGI 포토다이오드 및 AV 테스터 박스 필요).

Psychtoolbox 클라이언트 시각을 NTP 서버 시각에 맞춰 조정할 필요는 없다는 점에 유의하십시오. 대신 이벤트 발생 시점에 (`GetNTP` 클라이언트를 사용하여) 현재 NTP 서버(즉, 앰프) 시각을 조회합니다. 이벤트 발생 시점과 NTP 요청 시점 사이의 지연 및 네트워크 지연이 보정됩니다. 트래픽이 적은 로컬 네트워크에서는 NTP 동기화가 일반 동기화보다 훨씬 정확할 것으로 기대됩니다.

#### `NetStation('StartRecording')`

`NetStation`에 기록(recording)을 시작하도록 지시합니다.

#### `NetStation('StopRecording')`

`NetStation`에 기록(recording)을 중지하도록 지시합니다.

#### `NetStation('Event' [,code] [,starttime] [,duration] [,keycode1] [,keyvalue1] [...])`
#### `NetStation('EventNoAck' [,code] [,starttime] [,duration] [,keycode1] [,keyvalue1] [...])`

`NetStation` 호스트로 이벤트를 전송합니다. `'EventNoAck'` 변형은 이벤트 수신 확인 응답(acknowledgement)을 기다리지 않는 반면, `'Event'` 버전은 응답을 기다립니다. `'EventNoAck'` 명령은 기능 완결성을 위해 포함되어 있으나, 수신 확인 응답 대기를 생략하는 것은 바람직하지 않습니다. 타이밍이 중요한 요소라면 세션 내 나중 시점(예: 실험 종료 시 블록 단위)에 `Event` 명령을 일괄 전송할 수 있습니다.

- `code`: 4글자 이벤트 코드입니다 (예: `'STIM'`). 기본값: `'EVEN'`.
- `starttime`: 이벤트가 시작된 시각(**초(SECONDS)** 단위)입니다. `Screen('Flip')`이 반환한 VBL 시각을 이 매개변수로 전달할 수 있습니다. 기본값: 현재 시각.
- `duration`: 이벤트 지속 시간(**초(SECONDS)** 단위)입니다. 기본값: `0.001`.
- `keycode`: 키의 4글자 코드입니다 (예: `'tria'`).
- `keyvalue`: 키의 값입니다 (임의의 숫자 또는 문자열). `keycode`-`keyvalue` 쌍은 원하는 만큼 반복할 수 있습니다.

#### `NetStation('FlushReadbuffer');`

읽기 버퍼(read buffer)를 비웁니다.

### 참고 및 변경 이력

이 함수는 서드파티 GPL 오픈소스 툴박스인 TCP/UDP/IP Toolbox 2.0.5의 수정 버전을 사용합니다. 해당 툴박스는 Psychtoolbox에 포함되어 있으며 MathWorks 웹사이트에서도 구할 수 있습니다:
https://www.mathworks.com/matlabcentral/fileexchange/loadFile.do?objectId=345

이 툴박스는 통신 지연 시간(latency)을 낮추기 위해 수정되었습니다.

- 2006~2008: Gergely Csibra가 작성.
- 2005: Rick Gilmore의 루틴을 기반으로 함.
- 2008: Zhao Fan이 PC에 맞게 이식.
- Matt Mollison이 `int16` 이외의 값도 Net Station으로 전송할 수 있도록 이 함수를 수정.
- 2014: Justin Ales가 개선.
- 2015: Gergely Csibra가 통합 정리.
- 2017: Justin Ales가 개선.
- 2017: Andreas Widmann이 `GetNTPSynchronize` 추가.

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/NetStation.m` ([GitHub 최신 버전](https://raw.github.com/Psychtoolbox-3/Psychtoolbox-3/beta/Psychtoolbox/PsychHardware/NetStation.m) | [변경 이력](https://github.com/Psychtoolbox-3/Psychtoolbox-3/commits/beta/Psychtoolbox/PsychHardware/NetStation.m))
