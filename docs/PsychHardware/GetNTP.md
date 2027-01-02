# GetNTP — pnet 기반 경량 NTP 서버 시간 조회

> 📘 원문 번역본: [GetNTP — 원문 충실 번역](../../docs-full-ko/PsychHardware/GetNTP.md)

`pnet` UDP 소켓으로 네트워크 NTP 서버에 질의해 4점 타임스탬프, 네트워크 지연(`delay`), 왕복 시간(`rtt`)을 반환합니다.

## 자주 쓰는 예시

```matlab
socket = GetNTP('open', 'pool.ntp.org');
pkg = GetNTP('read', socket);
fprintf('RTT: %.3f ms, Delay: %.3f ms\n', pkg.rtt * 1000, pkg.delay * 1000);
GetNTP('close', socket);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `command` | 하위 명령(`'open'`, `'read'`, `'close'`) | 필수 |
| `hostname` / `socket` | `'open'` 시 NTP 서버 호스트명, `'read'`·`'close'` 시 열린 `pnet` 소켓 핸들 | 필수 |
| `dbg` | `'read'` 시 `true`로 주면 NTP 전체 헤더 디코딩 및 서버 송수신 시각 콘솔 출력 | `false` |
| `pkg` *(반환)* | `timestamps`(클라이언트 송신·서버 수신·서버 송신·클라이언트 수신), `delay`, `rtt` 필드를 담은 구조체 | — |

## 주의할 점

- NetStation EEG 동기화 타이밍 정밀도를 높이기 위해 내부 인자 검사와 예외 처리가 의도적으로 생략되어 있습니다.
- 소켓을 사용한 뒤에는 `GetNTP('close', socket)`으로 반드시 닫습니다.

---
<sub>출처: [psychtoolbox.org/docs/GetNTP](https://psychtoolbox.org/docs/GetNTP) · 확인: 2026-12-23 · 관련: [NetStation](NetStation.md), [NetStation('GetNTPSynchronize')](NetStation-GetNTPSynchronize.md)</sub>
