# Datapixx('DisableVideoLcd3D60Hz') — LCD 3D 60Hz 픽셀 구동 모드 끄기

> 📘 원문 번역본: [Datapixx('DisableVideoLcd3D60Hz') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-DisableVideoLcd3D60Hz.md)

VIEWPixx/3D에서 3D·60Hz 깜빡임 자극용 2프레임 주기 극성 반전 모드를 끄고, 일반 1프레임 주기 LCD 픽셀 극성 반전으로 되돌리는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('Open');
% ... 3D 또는 60Hz 깜빡임 자극 제시 종료 ...
Datapixx('DisableVideoLcd3D60Hz');  % 일반 LCD 픽셀 극성 반전으로 복귀
Datapixx('RegWrRd');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(추가 인자 없음)* | 명령 문자열 `'DisableVideoLcd3D60Hz'`만 전달 | — |

## 주의할 점

- 120Hz 주사율의 VIEWPixx/3D에서 `EnableVideoLcd3D60Hz`로 3D·60Hz 자극 잔상(DC 누적)을 방지한 뒤에는 반드시 이 명령으로 일반 픽셀 구동 상태로 복원해야 합니다.
- 호출 후 `RegWrRd`를 실행해야 즉시 하드웨어에 반영됩니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-DisableVideoLcd3D60Hz](https://psychtoolbox.org/docs/Datapixx-DisableVideoLcd3D60Hz) · 확인: 2026-12-24 · 관련: [Datapixx](Datapixx.md), [Datapixx('EnableVideoLcd3D60Hz')](Datapixx-EnableVideoLcd3D60Hz.md), [Datapixx('RegWrRd')](Datapixx-RegWrRd.md)</sub>
