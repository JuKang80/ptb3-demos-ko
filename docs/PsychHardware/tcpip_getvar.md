# tcpip_getvar — tcpip 연결에서 MATLAB 변수 수신

> 📘 원문 번역본: [tcpip_getvar — 원문 충실 번역](../../docs-full-ko/PsychHardware/tcpip_getvar.md)

원격 측에서 `tcpip_sendvar`로 보낸 MATLAB 변수를 `tcpip` 전용 프로토콜로 네트워크에서 수신해 반환하는 함수입니다.

## 자주 쓰는 예시

```matlab
receivedVar = tcpip_getvar(fid);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `ip_fid` | 열려 있는 `tcpip` 연결 핸들 | 필수 |

## 주의할 점

- 송신 측에서 짝 함수인 `tcpip_sendvar`로 보낸 변수를 수신하며, 2.x 툴박스 환경에서는 후속 함수인 `pnet_getvar`/`pnet_putvar` 사용이 권장됩니다.

---
<sub>출처: [psychtoolbox.org/docs/tcpip_getvar](https://psychtoolbox.org/docs/tcpip_getvar) · 확인: 2026-12-24 · 관련: [tcpip](tcpip.md), [tcpip_sendvar](tcpip_sendvar.md), [pnet_getvar](pnet_getvar.md)</sub>
