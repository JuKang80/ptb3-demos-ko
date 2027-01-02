# PsychRTBox('CloseAll') — 모든 RTBox 연결 닫기 및 드라이버 초기화

연결된 모든 RTBox 장치와의 연결을 닫고 `PsychRTBox` 드라이버 내부 상태를 완전히 초기화하는 명령입니다.

## 자주 쓰는 예시

```matlab
PsychRTBox('CloseAll');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(인자 없음)* | 모든 열린 RTBox 연결을 닫고 드라이버를 리셋 | — |

## 주의할 점

- 실험 스크립트 종료 블록이나 `try-catch` / `onCleanup` 정리 루틴에서 호출하면 포트 점유 누수를 방지할 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychRTBox](https://psychtoolbox.org/docs/PsychRTBox) · 확인: 2026-12-24 · 관련: [PsychRTBox](PsychRTBox.md), [PsychRTBox('Close')](PsychRTBox-Close.md), [PsychRTBox('Open')](PsychRTBox-Open.md)</sub>
