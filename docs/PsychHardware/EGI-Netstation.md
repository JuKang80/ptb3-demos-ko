# EGI Netstation — NetStation으로 제어하는 EEG 기록 시스템

Psychtoolbox `NetStation` 드라이버를 통해 네트워크(TCP/IP)로 제어·동기화하는 EGI Netstation EEG 기록 시스템 안내입니다.

## 자주 쓰는 예시

```matlab
[status, errMsg] = NetStation('Connect', '10.0.0.42');   % NetStation 호스트 연결
NetStation('Synchronize');                               % 호스트와 시계 동기화
NetStation('StartRecording');                            % EEG 기록 시작
NetStation('Disconnect', '10.0.0.42');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(없음)* | 개별 함수가 아니라 `NetStation` 제어 대상 하드웨어 항목 안내입니다 | — |

## 주의할 점

- 실제 연결·시계 동기화·기록 시작/중지·이벤트 마커 전송 등 모든 제어는 `NetStation` 함수의 하위 명령을 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychHardware](https://psychtoolbox.org/docs/PsychHardware) · 확인: 2026-12-26 · 관련: [NetStation](NetStation.md), [NetStation('Connect')](NetStation-Connect.md), [NetStation('Synchronize')](NetStation-Synchronize.md), [NetStation('Event')](NetStation-Event.md), [PsychHardware](PsychHardware.md)</sub>
