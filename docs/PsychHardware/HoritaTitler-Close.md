# HoritaTitler('Close') — HORITA 시리얼 연결 닫기

`HoritaTitler('Open')`으로 연 HORITA SCT-50 비디오 자막기와의 시리얼 포트 연결을 닫습니다.

## 자주 쓰는 예시

```matlab
HoritaTitler('Clear');
HoritaTitler('Close');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(인자 없음)* | 현재 열린 HORITA 시리얼 포트 연결을 닫음 | — |

## 주의할 점

- 실험 종료 시 또는 오류 복구 블록에서 호출해 시리얼 포트가 점유된 채 남지 않도록 합니다.
- 남아 있는 모든 시리얼 포트를 한꺼번에 정리하려면 `HoritaTitler('DeleteSerial')`을 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/HoritaTitler](https://psychtoolbox.org/docs/HoritaTitler) · 확인: 2026-12-25 · 관련: [HoritaTitler](HoritaTitler.md), [HoritaTitler('Open')](HoritaTitler-Open.md), [HoritaTitler('DeleteSerial')](HoritaTitler-DeleteSerial.md)</sub>
