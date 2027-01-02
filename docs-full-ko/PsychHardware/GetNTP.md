# GetNTP — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/GetNTP
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [GetNTP — pnet 기반 경량 NTP 서버 시간 조회](../../docs/PsychHardware/GetNTP.md)

---

##### > Psychtoolbox > PsychHardware

`GetNTP` — NTP 서버에서 시간 조회

```matlab
socket = GetNTP( 'open', 'hostname' )
pkg = GetNTP( 'read', socket[, dbg ] )
GetNTP( 'close', socket )
```

`GetNTP`는 네트워크를 통해 NTP 서버에서 시간을 조회하기 위한 매우 간단한 `pnet` 기반 NTP 클라이언트입니다.

먼저 `open` 명령으로 `pnet` 소켓을 생성해야 합니다. `read` 명령은 `timestamps`, `delay`, `rtt` 필드를 가진 구조체를 반환합니다. `pkg.timestamps`는 클라이언트 송신 시각, 서버 수신 시각, 서버 송신 시각, 클라이언트 수신 시각을 나타내는 4개의 타임스탬프 벡터입니다. `pkg.delay`는 NTP 명세에 정의된 네트워크 지연 시간(network delay)입니다. `pkg.rtt`는 왕복 시간(round-trip-time)입니다.

`dbg`가 참(`true`)이면 디버깅을 위해 NTP 서버의 기준 타임스탬프(reference timestamp)를 포함하여 NTP 헤더 전체를 디코딩해 반환 구조체에 추가합니다. 또한 서버 수신 및 송신 타임스탬프를 사람이 읽을 수 있는 형식으로 콘솔에 출력합니다.

`NetStation` 동기화 시 타이밍 성능을 개선하기 위해 모든 인수 검사 및 오류 처리가 의도적으로 생략되었다는 점에 유의합니다.

### 참고 문헌

Mills, D. L. (2006). Network Time Protocol Version 4 Reference and Implementation Guide. 2017년 5월 21일 열람: https://www.eecis.udel.edu/~mills/database/reports/ntp4/ntp4.pdf

### 저자

Andreas Widmann, University of Leipzig, 2017

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/GetNTP.m` ([GitHub에서 최신 버전 보기](https://raw.github.com/Psychtoolbox-3/Psychtoolbox-3/beta/Psychtoolbox/PsychHardware/GetNTP.m) | [변경 이력 보기](https://github.com/Psychtoolbox-3/Psychtoolbox-3/commits/beta/Psychtoolbox/PsychHardware/GetNTP.m))
