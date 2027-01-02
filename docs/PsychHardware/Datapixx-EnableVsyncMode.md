# Datapixx('EnableVsyncMode') — 디지털 출력 23번 VSYNC 모드 켜기

> 📘 원문 번역본: [Datapixx('EnableVsyncMode') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-EnableVsyncMode.md)

그래픽 카드의 VSYNC 신호를 디지털 출력 23번(핀 25)으로 직접 내보내도록 켜는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('Open');
Datapixx('DisablePixelMode');  % 픽셀 모드가 켜져 있으면 우선순위가 높으므로 해제
Datapixx('EnableVsyncMode');   % DOUT 23(핀 25)로 VSYNC 신호 출력
Datapixx('RegWrRd');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(추가 인자 없음)* | 명령 문자열 `'EnableVsyncMode'`만 전달 | — |

## 주의할 점

- 픽셀 모드(`EnablePixelMode`)가 동시에 켜져 있으면 픽셀 모드가 우선하므로, VSYNC 출력을 쓰려면 `DisablePixelMode`로 먼저 끕니다.
- 외부 계측 장비에 수직 동기 신호를 트리거로 보낼 때 유용하며, 해제하려면 `DisableVsyncMode`를 호출합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-EnableVsyncMode](https://psychtoolbox.org/docs/Datapixx-EnableVsyncMode) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('DisablePixelMode')](Datapixx-DisablePixelMode.md), [Datapixx('DisableVsyncMode')](Datapixx-DisableVsyncMode.md), [Datapixx('RegWrRd')](Datapixx-RegWrRd.md)</sub>
