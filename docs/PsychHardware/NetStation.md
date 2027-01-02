# NetStation — EGI NetStation EEG 기록 시스템 제어

> 📘 원문 번역본: [NetStation — 원문 충실 번역](../../docs-full-ko/PsychHardware/NetStation.md)

TCP/IP 네트워크로 EGI NetStation EEG 기록 시스템의 연결, 시계 동기화, 기록 시작·종료, 이벤트 마커 전송을 제어하는 함수입니다.

## 자주 쓰는 예시

```matlab
NetStation('Connect', '10.10.10.42');
NetStation('Synchronize', 2.5);
NetStation('StartRecording');
NetStation('Event', 'STIM', GetSecs, 0.001, 'tria', 1);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `command` | 하위 명령(`'Connect'`, `'Disconnect'`, `'Synchronize'`, `'GetNTPSynchronize'`, `'StartRecording'`, `'StopRecording'`, `'Event'`, `'EventNoAck'`, `'FlushReadbuffer'`) | 필수 |
| `varargin` | 호스트 IP, 포트, 동기화 한도, 이벤트 코드·타임스탬프·키-값 쌍 등 하위 명령별 인자 | 명령별 기본값 |
| `status`, `errormsg` *(반환)* | 성공 시 `0`, 실패 시 0이 아닌 코드 / 오류 메시지 문자열 | — |

## 주의할 점

- 내부적으로 저지연 통신을 위해 수정된 서드파티 오픈소스 TCP/UDP/IP Toolbox 2.0.5(GPL)를 사용합니다.
- 타이밍이 민감한 시행 구간에서는 이벤트를 즉시 보내는 대신 타임스탬프를 기록해 두었다가 블록이나 세션 후반에 `NetStation('Event')`로 몰아서 전송할 수 있습니다.
- 수신 확인을 생략하는 `EventNoAck`보다 일반 `Event` 사용이 권장됩니다.

---
<sub>출처: [psychtoolbox.org/docs/NetStation](https://psychtoolbox.org/docs/NetStation) · 확인: 2026-12-23 · 관련: [NetStation('Connect')](NetStation-Connect.md), [NetStation('Synchronize')](NetStation-Synchronize.md), [NetStation('StartRecording')](NetStation-StartRecording.md), [NetStation('Event')](NetStation-Event.md), [NetStation('Disconnect')](NetStation-Disconnect.md)</sub>
