# pnet_getvar — pnet 연결에서 MATLAB 변수 수신

> 📘 원문 번역본: [pnet_getvar — 원문 충실 번역](../../docs-full-ko/PsychHardware/pnet_getvar.md)

`pnet_putvar`가 TCP 연결 또는 단일 UDP 패킷으로 전송한 숫자·셀·구조체·객체 등 임의 타입의 MATLAB 변수를 원래 형태로 복원해 수신하는 함수입니다.

## 자주 쓰는 예시

```matlab
[var1, var2] = pnet_getvar(con);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `con` | `pnet`으로 열어 둔 TCP 연결 또는 수신 패킷이 대기 중인 UDP 소켓 핸들 | 필수 |

## 주의할 점

- 자체 비표준 직렬화 프로토콜을 사용하므로 송신 측에서 반드시 짝 함수인 `pnet_putvar`로 보낸 데이터와 함께 사용해야 합니다.
- UDP로 전송할 때는 직렬화된 변수 전체가 단일 UDP 패킷 크기 안에 들어가야 합니다.

---
<sub>출처: [psychtoolbox.org/docs/pnet_getvar](https://psychtoolbox.org/docs/pnet_getvar) · 확인: 2026-12-24 · 관련: [pnet_putvar](pnet_putvar.md), [pnet](pnet.md), [pnet_remote](pnet_remote.md)</sub>
