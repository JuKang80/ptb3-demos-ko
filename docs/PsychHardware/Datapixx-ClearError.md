# Datapixx('ClearError') — 저수준 전역 오류 상태 초기화

> 📘 원문 번역본: [Datapixx('ClearError') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-ClearError.md)

DATAPixx 저수준 라이브러리에 기록된 전역 오류 상태를 지우는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
errorCode = Datapixx('GetError');   % 현재 전역 오류 상태 확인
if errorCode ~= 0
    Datapixx('ClearError');         % 오류 상태 초기화
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(추가 인자 없음)* | 명령 문자열 `'ClearError'`만 전달 | — |

## 주의할 점

- 오류를 확인하기 전에 호출하면 직전 오류 코드가 사라지므로 `Datapixx('GetError')`로 상태를 먼저 읽고 필요 시 초기화합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-ClearError](https://psychtoolbox.org/docs/Datapixx-ClearError) · 확인: 2026-12-24 · 관련: [Datapixx](Datapixx.md), [Datapixx('GetError')](Datapixx-GetError.md)</sub>
