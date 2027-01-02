# tcpip_listen — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/tcpip_listen
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [tcpip_listen — 열린 소켓에서 연결 듣기](../../docs/PsychHardware/tcpip_listen.md)

---

##### > Psychtoolbox > PsychHardware > iViewXToolbox > tcp_udp_ip > tcpip

```matlab
TCPIP_LISTEN(socket)
```

열린 소켓에서 연결을 수신 대기합니다. 소켓은 먼저 `TCPIP_SERVSOCKET`으로 열어야 하며, 소켓과 연결은 모두 `TCPIP_CLOSE()`로 닫습니다.

대기 중인 연결이 있으면 해당 연결의 핸들러를 반환하고, 그렇지 않으면 `-1`을 반환합니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/iViewXToolbox/tcp_udp_ip/tcpip/tcpip_listen.m`
