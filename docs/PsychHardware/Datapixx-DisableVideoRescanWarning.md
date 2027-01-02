# Datapixx('DisableVideoRescanWarning') — 60Hz 리스캔 경고 사각형 끄기

> 📘 원문 번역본: [Datapixx('DisableVideoRescanWarning') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-DisableVideoRescanWarning.md)

비디오가 60Hz 리스캐닝(rescanning) 모드로 동작 중임을 알리는 빨간색 깜빡임 경고 사각형 표시를 끄는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('Open');
Datapixx('DisableVideoRescanWarning');  % 60Hz 리스캔 빨간 경고 사각형 숨기기
Datapixx('RegWrRd');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(추가 인자 없음)* | 명령 문자열 `'DisableVideoRescanWarning'`만 전달 | — |

## 주의할 점

- 60Hz 리스캔 모드에서 경고 표시가 시각 자극을 방해하지 않도록 끌 때 사용하며, 다시 표시하려면 `EnableVideoRescanWarning`을 호출합니다.
- 변경 사항을 적용하려면 `RegWrRd`를 함께 호출해야 합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-DisableVideoRescanWarning](https://psychtoolbox.org/docs/Datapixx-DisableVideoRescanWarning) · 확인: 2026-12-24 · 관련: [Datapixx](Datapixx.md), [Datapixx('EnableVideoRescanWarning')](Datapixx-EnableVideoRescanWarning.md), [Datapixx('RegWrRd')](Datapixx-RegWrRd.md)</sub>
