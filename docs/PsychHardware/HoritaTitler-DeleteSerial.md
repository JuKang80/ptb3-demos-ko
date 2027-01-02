# HoritaTitler('DeleteSerial') — 열려 있는 모든 시리얼 포트 닫기

이전 실행에서 닫히지 않고 남아 있는 모든 시리얼 포트 연결을 일괄 정리합니다.

## 자주 쓰는 예시

```matlab
HoritaTitler('DeleteSerial');
HoritaTitler('Open');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(인자 없음)* | 열려 있는 모든 시리얼 포트 연결을 강제로 닫음 | — |

## 주의할 점

- 스크립트 오류 등으로 이전 시리얼 핸들이 남아 `Open`이 실패하는 상황을 방지하기 위해, HORITA 초기화 직전에 먼저 실행하는 것이 권장됩니다.
- 다른 시리얼 장비 연결도 함께 닫힐 수 있으므로 다중 시리얼 장비를 쓰는 환경에서는 주의합니다.

---
<sub>출처: [psychtoolbox.org/docs/HoritaTitler](https://psychtoolbox.org/docs/HoritaTitler) · 확인: 2026-12-25 · 관련: [HoritaTitler](HoritaTitler.md), [HoritaTitler('Open')](HoritaTitler-Open.md), [HoritaTitler('Close')](HoritaTitler-Close.md)</sub>
