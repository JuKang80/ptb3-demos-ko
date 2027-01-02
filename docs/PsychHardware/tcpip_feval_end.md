# tcpip_feval_end — 원격 tcpip_feval 반환 인자 수신

> 📘 원문 번역본: [tcpip_feval_end — 원문 충실 번역](../../docs-full-ko/PsychHardware/tcpip_feval_end.md)

앞서 `tcpip_feval`로 원격 서버에 요청한 함수 실행의 결과 인자들을 지정한 개수만큼 수신하는 함수입니다.

## 자주 쓰는 예시

```matlab
tcpip_feval(fid, 2, 'size', rand(3, 4));
[nRows, nCols] = tcpip_feval_end(fid);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `ip_fid` | 원격 서버와 연결된 `tcpip` 핸들 | 필수 |

## 주의할 점

- 좌변의 출력 인자 개수는 직전 `tcpip_feval` 호출에서 지정한 `no_ret_args`와 일치해야 하며, `no_ret_args`를 `0`으로 지정했다면 이 함수를 호출하지 않습니다.

---
<sub>출처: [psychtoolbox.org/docs/tcpip_feval_end](https://psychtoolbox.org/docs/tcpip_feval_end) · 확인: 2026-12-24 · 관련: [tcpip](tcpip.md), [tcpip_feval](tcpip_feval.md), [tcpip_feval_server](tcpip_feval_server.md)</sub>
