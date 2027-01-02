# Datapixx('ResetAll') — 모든 장치 하드웨어 리셋 후 USB 재연결

> 📘 원문 번역본: [Datapixx('ResetAll') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-ResetAll.md)

연결된 모든 DATAPixx 계열 장치를 차례로 200마이크로초 동안 리셋하고 USB 연결을 끊었다가 다시 연결합니다.

## 자주 쓰는 예시

```matlab
Datapixx('ResetAll');    % 연결된 모든 장치 리셋 및 USB 재연결
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(없음)* | 이 명령은 입력 인자와 반환값이 없습니다 | — |

## 주의할 점

- 각 장치에 대해 200마이크로초 하드웨어 리셋 → USB 연결 해제 → USB 재연결 과정을 반복합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-ResetAll](https://psychtoolbox.org/docs/Datapixx-ResetAll) · 확인: 2026-12-24 · 관련: [Datapixx](Datapixx.md), [Datapixx('Reset')](Datapixx-Reset.md)</sub>
