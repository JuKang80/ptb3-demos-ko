# tcpip_feval — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/tcpip_feval
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [tcpip_feval — 원격 기계에서 함수 실행 요청 보내기](../../docs/PsychHardware/tcpip_feval.md)

---

##### > Psychtoolbox > PsychHardware > iViewXToolbox > tcp_udp_ip > tcpip

```matlab
tcpip_feval(ip_fid,no_ret_args,'fun_name',arg1,arg2,...)
```

원격 `"feval"` 함수입니다. 인자(`arg1, arg2, ...`)와 함께 `'fun_name'`을 실행하라는 요청을 서버로 전송합니다.

`no_ret_args`는 반환 인자의 개수를 지정합니다. 반환 인자 개수가 `0`보다 크면 나중에 `tcpip_feval_end`를 사용하여 반환 인자를 받아오십시오.

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/iViewXToolbox/tcp_udp_ip/tcpip/tcpip_feval.m`
