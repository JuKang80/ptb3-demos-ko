# IOPort('Purge') — 읽기·쓰기 대기 데이터 버리기

> 📘 원문 번역본: [IOPort('Purge') — 원문 충실 번역](../../docs-full-ko/PsychHardware/IOPort-Purge.md)

지정한 `IOPort` 장치의 입력·출력 버퍼에 대기 중인 미처리 데이터를 모두 폐기(purge)합니다.

## 자주 쓰는 예시

```matlab
IOPort('Purge', portHandle);
[data, timestamp] = IOPort('Read', portHandle, 1, 4);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `handle` | `IOPort('OpenSerialPort')`로 얻은 입출력 포트 장치 핸들 | 필수 |

## 주의할 점

- 아직 읽지 않은 수신 데이터와 아직 전송되지 않은 송신 데이터를 모두 버립니다.
- 새 시행(trial) 직전에 잔여 바이트를 비울 때 유용하며, 전송 완료를 기다릴 때는 `IOPort('Flush')`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/IOPort-Purge](https://psychtoolbox.org/docs/IOPort-Purge) · 확인: 2026-12-23 · 관련: [IOPort](IOPort.md), [IOPort('Flush')](IOPort-Flush.md), [IOPort('Write'/'Read')](IOPort-Write-Read.md), [IOPort('BytesAvailable')](IOPort-BytesAvailable.md)</sub>
