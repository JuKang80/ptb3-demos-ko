# pnet_remote — 원격 MATLAB 세션 식 평가·변수 교환·제어

> 📘 원문 번역본: [pnet_remote — 원문 충실 번역](../../docs-full-ko/PsychHardware/pnet_remote.md)

`pnet` TCP/IP 연결 위에서 원격 MATLAB 세션을 서버 모드로 실행하고, 클라이언트 세션에서 비차단 식 평가(`eval`), 변수 업로드(`PUT`)·다운로드(`GET`), 스크립트 전송(`PUTSCRIPT`), 실행 중단(`BREAK`)을 수행하는 함수입니다.

## 자주 쓰는 예시

```matlab
% 서버 MATLAB 세션 (포트 5678 대기)
pnet_remote('server', 5678);

% 클라이언트 MATLAB 세션
con = pnet_remote('connect', '127.0.0.1', 5678);
pnet_remote(con, 'PUT', 'x', 1:10);
pnet_remote(con, 'eval', 'y = mean(x);');
yVal = pnet_remote(con, 'GET', 'y');
pnet_remote(con, 'close');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `con` | `'connect'`로 얻은 연결 핸들(반환값 없는 명령은 핸들 배열 일괄 전달 가능) | `'server'`, `'connect'`, `'GET_BREAK'` 시 불필요 |
| `command` | `'server'`, `'serverat'`, `'connect'`, `'close'`, `'eval'`, `'status'`, `'PUT'`, `'GET'`, `'PUTSCRIPT'`, `'BREAK'`, `'GET_BREAK'` | 필수 |
| `varargin` | 호스트(기본 `'localhost'`), 포트(기본 `5678`), 평가 식 문자열, 이름-값 쌍, 스크립트 이름 등 | 명령별 기본값 |

## 주의할 점

- `'eval'`은 비차단으로 실행되며 원격 상태는 `'status'`(`'busy'`, `'ready'`, `'error'`)로 폴링하고, `'GET'`은 결과를 수신할 때까지 차단 대기합니다.
- `'BREAK'` 중단 신호는 원격 스크립트 내부에서 `pnet_remote('GET_BREAK')`를 주기적으로 호출할 때만 감지되어 오류를 발생시킵니다.
- `'PUTSCRIPT'`는 원격 호스트 검색 경로의 `PNET_PUTSCRIPTS` 폴더에 파일을 올리며, 원격 OS가 다른 MEX 파일은 확장자까지 명시해야 합니다.

---
<sub>출처: [psychtoolbox.org/docs/pnet_remote](https://psychtoolbox.org/docs/pnet_remote) · 확인: 2026-12-24 · 관련: [pnet](pnet.md), [pnet_putvar](pnet_putvar.md), [pnet_getvar](pnet_getvar.md), [tcp_udp_ip](tcp_udp_ip.md)</sub>
