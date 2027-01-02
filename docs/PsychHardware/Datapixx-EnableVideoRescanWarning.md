# Datapixx('EnableVideoRescanWarning') — 60Hz 리스캔 경고 표시 켜기

> 📘 원문 번역본: [Datapixx('EnableVideoRescanWarning') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-EnableVideoRescanWarning.md)

비디오가 60Hz 리스캐닝(rescanning) 모드로 동작 중임을 알리는 빨간색 깜빡임 경고 사각형을 화면에 표시하도록 켜는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('Open');
Datapixx('EnableVideoRescanWarning');  % 60Hz 리스캔 경고 사각형 켜기
Datapixx('RegWrRd');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(추가 인자 없음)* | 명령 문자열 `'EnableVideoRescanWarning'`만 전달 | — |

## 주의할 점

- 기본값으로 켜져 있으며, 경고 사각형을 숨겨야 할 때는 `DisableVideoRescanWarning`을 호출합니다.
- 호출 후 `RegWrRd`를 실행해야 즉시 적용됩니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-EnableVideoRescanWarning](https://psychtoolbox.org/docs/Datapixx-EnableVideoRescanWarning) · 확인: 2026-12-24 · 관련: [Datapixx](Datapixx.md), [Datapixx('DisableVideoRescanWarning')](Datapixx-DisableVideoRescanWarning.md), [Datapixx('RegWrRd')](Datapixx-RegWrRd.md)</sub>
