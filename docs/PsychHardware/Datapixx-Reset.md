# Datapixx('Reset') — DATAPixx 하드웨어 리셋 후 USB 재연결

> 📘 원문 번역본: [Datapixx('Reset') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-Reset.md)

DATAPixx 하드웨어를 200마이크로초 동안 리셋하고 USB 연결을 끊었다가 다시 연결합니다.

## 자주 쓰는 예시

```matlab
Datapixx('Reset');    % 하드웨어 200µs 리셋 후 USB 재연결
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(없음)* | 이 명령은 입력 인자와 반환값이 없습니다 | — |

## 주의할 점

- 실행 순서: 200마이크로초 하드웨어 리셋 → USB 연결 해제 → USB 재연결 순으로 진행됩니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-Reset](https://psychtoolbox.org/docs/Datapixx-Reset) · 확인: 2026-12-24 · 관련: [Datapixx](Datapixx.md), [Datapixx('ResetAll')](Datapixx-ResetAll.md)</sub>
