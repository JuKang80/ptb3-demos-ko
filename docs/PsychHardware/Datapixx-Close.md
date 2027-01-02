# Datapixx('Close') — Datapixx 장치 연결 닫기

> 📘 원문 번역본: [Datapixx('Close') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-Close.md)

DATAPixx 장치 사용을 마친 뒤 연결을 안전하게 닫고 리소스를 해제하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('Open');
% ... 실험 자극 및 데이터 수집 실행 ...
Datapixx('Close');                  % 실험 종료 시 Datapixx 연결 닫기
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(추가 인자 없음)* | 명령 문자열 `'Close'`만 전달 | — |

## 주의할 점

- 실험 스크립트에 `try`/`catch` 블록을 두고 오류로 중단될 때도 `Datapixx('Close')`가 호출되도록 정리하면 다음 실행 시 포트 충돌을 막을 수 있습니다.
- 닫은 뒤 다시 장치를 제어하려면 `Datapixx('Open')`을 먼저 호출해야 합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-Close](https://psychtoolbox.org/docs/Datapixx-Close) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('Open')](Datapixx-Open.md)</sub>
