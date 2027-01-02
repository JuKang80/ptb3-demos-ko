# Datapixx('Open') — Datapixx 장치 열기

> 📘 원문 번역본: [Datapixx('Open') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-Open.md)

다른 모든 `Datapixx` 하위 명령을 호출하기 전에 장치 연결을 여는 초기화 명령입니다.

## 자주 쓰는 예시

```matlab
isReady = Datapixx('Open');  % Datapixx 장치 열기
if ~isReady
    error('Datapixx 장치를 열 수 없습니다.');
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `isReady` *(반환)* | 장치 열기 성공·사용 가능 상태 | — |

## 주의할 점

- 실험 스크립트에서 다른 `Datapixx` 명령보다 먼저 호출해야 하며, 실험 종료 시에는 `Datapixx('Close')`로 닫습니다.
- 장치가 이미 열려 있는지 확인할 때는 `IsReady`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-Open](https://psychtoolbox.org/docs/Datapixx-Open) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('IsReady')](Datapixx-IsReady.md), [Datapixx('Close')](Datapixx-Close.md)</sub>
