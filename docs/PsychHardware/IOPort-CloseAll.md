# IOPort('CloseAll') — 열려 있는 모든 입출력 포트 닫기

> 📘 원문 번역본: [IOPort('CloseAll') — 원문 충실 번역](../../docs-full-ko/PsychHardware/IOPort-CloseAll.md)

장치 종류와 관계없이 `IOPort`로 열어 둔 모든 입출력 포트 핸들을 한꺼번에 닫고 자원을 해제합니다.

## 자주 쓰는 예시

```matlab
IOPort('CloseAll');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(인자 없음)* | 열려 있는 모든 `IOPort` 장치를 닫고 관련 자원을 해제 | — |

## 주의할 점

- 실험 종료 정리 루틴이나 오류 복구 단계에서 `sca`와 함께 호출해 시리얼 포트 점유를 깔끔하게 해제합니다.
- 특정 포트 하나만 닫아야 할 때는 `IOPort('Close', portHandle)`을 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/IOPort-CloseAll](https://psychtoolbox.org/docs/IOPort-CloseAll) · 확인: 2026-12-23 · 관련: [IOPort](IOPort.md), [IOPort('Close')](IOPort-Close.md), [IOPort('OpenSerialPort')](IOPort-OpenSerialPort.md)</sub>
