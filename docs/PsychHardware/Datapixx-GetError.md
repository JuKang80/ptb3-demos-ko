# Datapixx('GetError') — 저수준 라이브러리 전역 오류 상태 조회

> 📘 원문 번역본: [Datapixx('GetError') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-GetError.md)

Datapixx 저수준 라이브러리의 현재 전역 오류 상태 값을 읽어 반환하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
errCode = Datapixx('GetError');  % 저수준 라이브러리 오류 상태 조회
if errCode ~= 0
    Datapixx('ClearError');      % 확인 후 오류 상태 초기화
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `error` *(반환)* | 저수준 라이브러리의 전역 오류 상태 값 | — |

## 주의할 점

- 오류를 확인한 뒤 상태를 초기화하려면 `ClearError`를 호출합니다.
- 장치 통신이나 설정 명령 직후 이상 동작을 진단할 때 활용할 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-GetError](https://psychtoolbox.org/docs/Datapixx-GetError) · 확인: 2026-12-24 · 관련: [Datapixx](Datapixx.md), [Datapixx('ClearError')](Datapixx-ClearError.md), [Datapixx('IsReady')](Datapixx-IsReady.md)</sub>
