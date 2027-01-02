# pnet_putvar — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/pnet_putvar
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [pnet_putvar — pnet 연결로 MATLAB 변수 보내기](../../docs/PsychHardware/pnet_putvar.md)

---

##### > Psychtoolbox > PsychHardware > iViewXToolbox > tcp_udp_ip

`PNET_PUTVAR` — 임의 타입의 MATLAB 변수(들)를 `PNET` 연결을 통해 전송합니다.

### 구문 (Syntax)

```matlab
pnet_putvar(con,variable1,variable2.....)
```

TCP 연결을 통해 MATLAB 변수를 전송합니다. 전송된 변수는 반드시 `PNET_GETVAR`로 수신해야 합니다. 변수(또는 변수들)가 하나의 UDP 패킷 안에 들어갈 수 있다면 UDP 패킷과 함께 사용할 수도 있습니다.

### 관련 항목 (See also)

`PNET_GETVAR`, `PNET`, `PNET_REMOTE`

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/iViewXToolbox/tcp_udp_ip/pnet_putvar.m`
