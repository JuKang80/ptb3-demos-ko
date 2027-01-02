# tcpip_readln — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/tcpip_readln
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [tcpip_readln — 개행으로 끝나는 한 줄 읽기](../../docs/PsychHardware/tcpip_readln.md)

---

##### > Psychtoolbox > PsychHardware > iViewXToolbox > tcp_udp_ip > tcpip

```matlab
[str,ok]=tcpip_readln(fid,len)
```

- `fid`: 파일 ID입니다.
- `len`: 읽을 최대 길이입니다.

개행 문자(`LF`)로 끝나는 한 줄의 문자를 읽습니다. 현재 시점에 (`LF`까지의) 완전한 한 줄을 사용할 수 없으면 빈 문자열이 반환됩니다. `CR`과 `LF` 문자는 반환되는 문자열에 포함되지 않습니다.

완전한 한 줄을 수신한 경우 `ok`를 `1`로 반환합니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/iViewXToolbox/tcp_udp_ip/tcpip/tcpip_readln.m`
