# tcpip_feval_end — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/tcpip_feval_end
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [tcpip_feval_end — 원격 feval 반환 인자 받기](../../docs/PsychHardware/tcpip_feval_end.md)

---

##### > Psychtoolbox > PsychHardware > iViewXToolbox > tcp_udp_ip > tcpip

```matlab
[arg1,arg2,...]=tcpip_feval_end(ip_fid)
```

원격 `feval`로부터 반환 인자를 가져옵니다.

`tcpip_feval(...)`을 호출할 때 지정한 개수만큼의 인자를 반드시 받아야 합니다. 인자 개수를 `0`으로 지정했다면 이 함수를 아예 호출하지 마십시오!

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/iViewXToolbox/tcp_udp_ip/tcpip/tcpip_feval_end.m`
