# IOPort('Flush') — 쓰기 대기 데이터 전송 완료 대기

> 📘 원문 번역본: [IOPort('Flush') — 원문 충실 번역](../../docs-full-ko/PsychHardware/IOPort-Flush.md)

지정한 `IOPort` 장치의 출력 버퍼에 대기 중인 데이터를 모두 내보내고(flush) 전송이 완전히 끝날 때까지 기다립니다.

## 자주 쓰는 예시

```matlab
IOPort('Write', portHandle, uint8([65 10]), 0);
IOPort('Flush', portHandle);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `handle` | `IOPort('OpenSerialPort')`로 얻은 입출력 포트 장치 핸들 | 필수 |

## 주의할 점

- 데이터를 삭제하지 않고 실제 물리 포트로의 전송 완료를 보장합니다.
- 아직 읽거나 쓰지 않은 대기 데이터를 폐기하려면 `IOPort('Purge')`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/IOPort-Flush](https://psychtoolbox.org/docs/IOPort-Flush) · 확인: 2026-12-23 · 관련: [IOPort](IOPort.md), [IOPort('Purge')](IOPort-Purge.md), [IOPort('Write'/'Read')](IOPort-Write-Read.md)</sub>
