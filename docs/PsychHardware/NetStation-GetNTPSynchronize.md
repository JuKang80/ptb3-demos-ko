# NetStation('GetNTPSynchronize') — 앰프 내장 NTP 서버와 동기화

EGI 앰프 내장 NTP 서버와 EGI N-type(`eci_NTPClockSynch`) 방식으로 시각을 동기화합니다.

## 자주 쓰는 예시

```matlab
[status, errMsg] = NetStation('GetNTPSynchronize', '10.10.10.51');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `ntpserver` | NTP 서버(앰프) IP 주소 문자열(예: `'10.10.10.51'`) | 필수 |
| `status`, `errormsg` *(반환)* | 성공 시 `0` / 오류 메시지 문자열 | — |

## 주의할 점

- Psychtoolbox 클라이언트 시계를 직접 NTP에 맞출 필요 없이 이벤트 시점에 GetNTP 클라이언트로 앰프 시각을 조회하며, 이벤트·네트워크 지연을 보정합니다.
- 공식 검증 조합은 400 시리즈 앰프 + NetStation 5.3 + Linux Psychtoolbox이며, 다른 조합에서는 EGI 포토다이오드와 AV 테스터 박스로 타이밍을 점검해야 합니다.
- 조용한 로컬 네트워크 환경에서는 일반 `NetStation('Synchronize')`보다 높은 정밀도를 기대할 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/NetStation](https://psychtoolbox.org/docs/NetStation) · 확인: 2026-12-25 · 관련: [NetStation](NetStation.md), [NetStation('Synchronize')](NetStation-Synchronize.md), [NetStation('Event')](NetStation-Event.md)</sub>
