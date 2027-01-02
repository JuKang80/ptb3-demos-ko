# pnet_getvar — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/pnet_getvar
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [pnet_getvar — pnet으로 MATLAB 변수 받기](../../docs/PsychHardware/pnet_getvar.md)

---

##### > Psychtoolbox > PsychHardware > iViewXToolbox > tcp_udp_ip

`PNET_GETVAR` — `pnet`으로부터 임의의 MATLAB 변수(숫자 배열, 셀 배열, 구조체 배열 또는 객체 배열)를 가져옵니다.

### 구문 (Syntax)

```matlab
[variable1, variable2,.....]=pnet_getvar(con)
```

`PNET_PUTVAR`로 전송된 MATLAB 변수를 TCP 연결을 통해 수신합니다. 이 변수 전송은 자체적인 비표준 프로토콜을 사용합니다. 변수(또는 변수들)가 하나의 UDP 패킷 안에 들어갈 수 있다면 UDP 패킷과 함께 사용할 수도 있습니다.

### 관련 항목 (See also)

`PNET_PUTVAR`, `PNET`, `PNET_REMOTE`

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/iViewXToolbox/tcp_udp_ip/pnet_getvar.m`
