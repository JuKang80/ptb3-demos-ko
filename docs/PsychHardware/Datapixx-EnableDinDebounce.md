# Datapixx('EnableDinDebounce') — 디지털 입력 30ms 디바운스 켜기

> 📘 원문 번역본: [Datapixx('EnableDinDebounce') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-EnableDinDebounce.md)

디지털 입력(DIN)에서 첫 전이를 즉시 기록한 뒤 이어지는 30ms 동안의 후속 전이를 무시해 버튼 박스의 접점 떨림(contact bounce) 잡음을 제거하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('Open');
Datapixx('EnableDinDebounce');      % 버튼 박스용 30ms 디바운스 켜기
Datapixx('RegWrRd');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(추가 인자 없음)* | 명령 문자열 `'EnableDinDebounce'`만 전달 | — |

## 주의할 점

- 첫 번째 신호 전이는 지연 없이 즉시 기록되고 이후 30ms 내의 떨림만 차단됩니다.
- 병렬 포트 데이터처럼 30ms보다 빠르게 변하는 디지털 트리거를 기록할 때는 `DisableDinDebounce`로 꺼야 합니다(예제: `DatapixxDin*Demo`).

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-EnableDinDebounce](https://psychtoolbox.org/docs/Datapixx-EnableDinDebounce) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('DisableDinDebounce')](Datapixx-DisableDinDebounce.md), [Datapixx('GetDinStatus')](Datapixx-GetDinStatus.md), [Datapixx('RegWrRd')](Datapixx-RegWrRd.md)</sub>
