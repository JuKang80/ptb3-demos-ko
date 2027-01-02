# IOPort('Close') — 지정한 입출력 포트 닫기

> 📘 원문 번역본: [IOPort('Close') — 원문 충실 번역](../../docs-full-ko/PsychHardware/IOPort-Close.md)

열려 있는 특정 `IOPort` 장치 핸들을 닫고 해당 포트 자원을 해제합니다.

## 자주 쓰는 예시

```matlab
portHandle = IOPort('OpenSerialPort', portName);
% 시리얼 통신 수행
IOPort('Close', portHandle);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `handle` | 닫을 입출력 포트 장치 핸들(모든 `IOPort` 장치 유형 지원) | 필수 |

## 주의할 점

- 실험이 예외로 중단되어도 포트가 잠긴 채 남지 않도록 `try ... catch` 또는 `onCleanup`에서 `IOPort('Close', portHandle)`을 호출합니다.
- 열려 있는 모든 포트를 한 번에 닫으려면 `IOPort('CloseAll')`을 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/IOPort-Close](https://psychtoolbox.org/docs/IOPort-Close) · 확인: 2026-12-23 · 관련: [IOPort](IOPort.md), [IOPort('CloseAll')](IOPort-CloseAll.md), [IOPort('OpenSerialPort')](IOPort-OpenSerialPort.md)</sub>
