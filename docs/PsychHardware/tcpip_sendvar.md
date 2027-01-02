# tcpip_sendvar — tcpip 연결로 MATLAB 변수 전송

MATLAB 변수를 `tcpip` 전용 프로토콜로 네트워크를 통해 원격 MATLAB 세션(`tcpip_getvar`)에 전송하는 함수입니다.

## 자주 쓰는 예시

```matlab
ret = tcpip_sendvar(fid, trialMatrix);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `ip_fid` | 열려 있는 `tcpip` 연결 핸들 | 필수 |
| `var` | 원격으로 전송할 MATLAB 변수 | 필수 |

## 주의할 점

- 수신 측에서는 짝 함수인 `tcpip_getvar`로 변수를 복원하며, 2.x 툴박스 환경에서는 `pnet_putvar`/`pnet_getvar` 사용이 권장됩니다.

---
<sub>출처: [psychtoolbox.org/docs/tcpip_sendvar](https://psychtoolbox.org/docs/tcpip_sendvar) · 확인: 2026-12-24 · 관련: [tcpip](tcpip.md), [tcpip_getvar](tcpip_getvar.md), [pnet_putvar](pnet_putvar.md)</sub>
