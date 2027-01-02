# pnet_putvar — pnet 연결로 MATLAB 변수 전송

> 📘 원문 번역본: [pnet_putvar — 원문 충실 번역](../../docs-full-ko/PsychHardware/pnet_putvar.md)

숫자 배열, 셀 배열, 구조체, 객체 등 임의 타입의 MATLAB 변수들을 `pnet` TCP 연결(또는 단일 UDP 패킷)을 통해 원격 MATLAB 세션으로 전송하는 함수입니다.

## 자주 쓰는 예시

```matlab
pnet_putvar(con, trialData, responseMatrix);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `con` | `pnet`으로 연 TCP 연결 또는 UDP 소켓 핸들 | 필수 |
| `variable1, variable2, ...` | 전송할 MATLAB 변수(임의 개수·타입) | 1개 이상 필수 |

## 주의할 점

- 수신 측에서는 반드시 `pnet_getvar(con)`으로 변수를 받아야 하며, UDP 패킷으로 전송할 때는 전체 변수가 단일 패킷 한도 내에 수용되어야 합니다.

---
<sub>출처: [psychtoolbox.org/docs/pnet_putvar](https://psychtoolbox.org/docs/pnet_putvar) · 확인: 2026-12-24 · 관련: [pnet_getvar](pnet_getvar.md), [pnet](pnet.md), [pnet_remote](pnet_remote.md)</sub>
