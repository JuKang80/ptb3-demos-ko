# tcpip_sendfile — tcpip 연결로 로컬 파일 전송

> 📘 원문 번역본: [tcpip_sendfile — 원문 충실 번역](../../docs-full-ko/PsychHardware/tcpip_sendfile.md)

로컬 디스크의 파일을 `tcpip` 전용 프로토콜로 네트워크를 통해 원격 측(`tcpip_getfile`)에 전송하는 함수입니다.

## 자주 쓰는 예시

```matlab
ret = tcpip_sendfile(fid, 'stimulus_data.mat');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `ip_fid` | 열려 있는 `tcpip` 연결 핸들 | 필수 |
| `name` | 전송할 로컬 파일 이름 문자열 | 필수 |

## 주의할 점

- 자체 프로토콜을 사용하므로 수신 측에서는 반드시 짝 함수인 `tcpip_getfile`로 받아야 합니다.

---
<sub>출처: [psychtoolbox.org/docs/tcpip_sendfile](https://psychtoolbox.org/docs/tcpip_sendfile) · 확인: 2026-12-24 · 관련: [tcpip](tcpip.md), [tcpip_getfile](tcpip_getfile.md), [tcpip_open](tcpip_open.md)</sub>
