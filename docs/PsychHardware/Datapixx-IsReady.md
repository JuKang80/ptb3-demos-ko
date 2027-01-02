# Datapixx('IsReady') — Datapixx 열림·사용 가능 여부 조회

> 📘 원문 번역본: [Datapixx('IsReady') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-IsReady.md)

Datapixx 장치가 성공적으로 열려 명령을 실행할 수 있는 상태인지 확인하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
if ~Datapixx('IsReady')
    Datapixx('Open');  % 아직 열리지 않았으면 장치 열기
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `isReady` *(반환)* | Datapixx가 정상적으로 열려 사용 가능하면 `0`이 아닌 값, 아니면 `0` | — |

## 주의할 점

- 중복 `Open` 호출을 피하거나 실험 종료 정리(`Close`) 전 장치 연결 상태를 확인할 때 유용합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-IsReady](https://psychtoolbox.org/docs/Datapixx-IsReady) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('Open')](Datapixx-Open.md), [Datapixx('Close')](Datapixx-Close.md)</sub>
