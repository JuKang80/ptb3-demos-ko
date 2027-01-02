# tcpip_sendfile — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/tcpip_sendfile
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [tcpip_sendfile — tcpip으로 파일 보내기](../../docs/PsychHardware/tcpip_sendfile.md)

---

##### > Psychtoolbox > PsychHardware > iViewXToolbox > tcp_udp_ip > tcpip

```matlab
ret = tcpip_sendfile(ip_fid,name)
```

- `ip_fid`: `tcpip` 채널 번호입니다.
- `name`: 전송할 파일의 이름입니다.
- `ret`: 반환 값입니다.

`tcpip`을 사용하여 네트워크를 통해 파일을 전송합니다. 자체 프로토콜을 사용합니다. `tcpip_getfile`도 참고하십시오.

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/iViewXToolbox/tcp_udp_ip/tcpip/tcpip_sendfile.m`
