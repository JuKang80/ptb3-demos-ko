# tcpip_getfile — tcpip 연결로 파일 수신·저장

> 📘 원문 번역본: [tcpip_getfile — 원문 충실 번역](../../docs-full-ko/PsychHardware/tcpip_getfile.md)

원격 측에서 `tcpip_sendfile`로 전송한 파일을 `tcpip` 전용 프로토콜로 네트워크에서 수신해 지정한 파일 이름으로 로컬 디스크에 저장하는 함수입니다.

## 자주 쓰는 예시

```matlab
ret = tcpip_getfile(fid, 'received_data.mat');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `ip_fid` | 열려 있는 `tcpip` 연결 핸들 | 필수 |
| `name` | 수신한 데이터를 저장할 로컬 파일 이름 문자열 | 필수 |

## 주의할 점

- 자체 프로토콜을 사용하므로 송신 측에서 반드시 짝 함수인 `tcpip_sendfile`로 전송해야 정상 수신됩니다.

---
<sub>출처: [psychtoolbox.org/docs/tcpip_getfile](https://psychtoolbox.org/docs/tcpip_getfile) · 확인: 2026-12-24 · 관련: [tcpip](tcpip.md), [tcpip_sendfile](tcpip_sendfile.md), [tcpip_open](tcpip_open.md)</sub>
