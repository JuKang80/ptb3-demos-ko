# tcpip_feval — 원격 MATLAB 서버에 함수 실행 요청 전송

> 📘 원문 번역본: [tcpip_feval — 원문 충실 번역](../../docs-full-ko/PsychHardware/tcpip_feval.md)

연결된 원격 MATLAB 서버(`tcpip_feval_server` 또는 `tcpip_calc_server`)에 함수 이름과 입력 인자를 보내 원격/병렬로 함수를 실행하도록 요청하는 함수입니다.

## 자주 쓰는 예시

```matlab
tcpip_feval(fid, 1, 'mean', [10 20 30]);
result = tcpip_feval_end(fid);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `ip_fid` | 원격 서버와 연결된 `tcpip` 핸들 | 필수 |
| `no_ret_args` | 원격 함수에서 돌려받을 반환 인자 개수(`0` 이상 정수) | 필수 |
| `'fun_name'` | 원격 서버에서 실행할 MATLAB 함수 이름 문자열 | 필수 |
| `arg1, arg2, ...` | 원격 함수에 전달할 입력 인자 목록 | 인자 없는 함수 호출 |

## 주의할 점

- `no_ret_args > 0`인 경우 반드시 `tcpip_feval_end(ip_fid)`를 호출해 지정한 개수만큼 반환 인자를 수령해야 하며, `no_ret_args == 0`이면 `tcpip_feval_end`를 호출하지 않습니다.

---
<sub>출처: [psychtoolbox.org/docs/tcpip_feval](https://psychtoolbox.org/docs/tcpip_feval) · 확인: 2026-12-24 · 관련: [tcpip](tcpip.md), [tcpip_feval_end](tcpip_feval_end.md), [tcpip_feval_server](tcpip_feval_server.md), [tcpip_calc_server](tcpip_calc_server.md)</sub>
