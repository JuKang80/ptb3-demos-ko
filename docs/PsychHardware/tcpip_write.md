# tcpip_write — tcpip 연결로 임의 타입 배열 전송

열린 `tcpip` 연결을 통해 문자열 또는 숫자 배열(`double`, `uint16` 등)을 네트워크 바이트 순서로 전송하고, 전송에 실패해 남은 미전송 문자를 반환하는 함수입니다.

## 자주 쓰는 예시

```matlab
unsent = tcpip_write(fid, 'Hello World!');
unsent = tcpip_write(fid, double(23), uint16([1 3 0 1024]));
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `fid` | `tcpip_open` 등이 반환한 스칼라 연결 핸들(첫 인자가 `char`이면 마지막 사용 연결에 전송) | 마지막 사용 연결 |
| `arg2, arg3, ...` | 전송할 임의 데이터 타입의 문자열·숫자 배열 | 1개 이상 필수 |

## 주의할 점

- `char` 배열은 문자 1개당 1바이트로, 숫자 배열은 원래 타입 크기를 유지하되 네트워크 바이트 순서로 변환되어 전송됩니다.
- 모든 데이터가 정상 전송되면 빈 `char` 배열을 반환하며, 통신 문제가 생기면 보내지 못한 나머지 문자를 `unsent`로 돌려줍니다.

---
<sub>출처: [psychtoolbox.org/docs/tcpip_write](https://psychtoolbox.org/docs/tcpip_write) · 확인: 2026-12-24 · 관련: [tcpip](tcpip.md), [tcpip_open](tcpip_open.md), [tcpip_read](tcpip_read.md), [tcpip_status](tcpip_status.md)</sub>
