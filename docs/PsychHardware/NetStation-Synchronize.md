# NetStation('Synchronize') — 연결된 호스트와 시계 동기화

자극 제시 컴퓨터와 연결된 EGI NetStation 호스트 간의 시계를 지정한 오차 한도 이내로 동기화합니다.

## 자주 쓰는 예시

```matlab
[status, errMsg] = NetStation('Synchronize', 2.5);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `SynchLimit` | 허용 최대 동기화 오차(밀리초 단위) | `2.5` (ms) |
| `status`, `errormsg` *(반환)* | 성공 시 `0` / 오류 메시지 문자열 | — |

## 주의할 점

- 긴 실험에서는 시계 드리프트(drift)를 줄이기 위해 블록 사이나 휴식 구간마다 다시 동기화합니다.
- 400 시리즈 앰프와 로컬 네트워크 환경에서는 NTP 기반 `NetStation('GetNTPSynchronize')`를 대안으로 사용할 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/NetStation](https://psychtoolbox.org/docs/NetStation) · 확인: 2026-12-25 · 관련: [NetStation](NetStation.md), [NetStation('GetNTPSynchronize')](NetStation-GetNTPSynchronize.md), [NetStation('StartRecording')](NetStation-StartRecording.md)</sub>
