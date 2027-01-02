# Datapixx('EnableVideoLcd3D60Hz') — LCD 3D 60Hz 픽셀 극성 반전 켜기

> 📘 원문 번역본: [Datapixx('EnableVideoLcd3D60Hz') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-EnableVideoLcd3D60Hz.md)

120Hz VIEWPixx/3D에서 프레임 순차 3D 정지 이미지나 60Hz 깜빡임 자극을 제시할 때 LCD 픽셀의 DC 누적과 잔상을 막도록 픽셀 극성 반전 주기를 2프레임마다 1회로 바꾸는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('Open');
Datapixx('EnableVideoLcd3D60Hz');   % 3D 정지 자극·60Hz 플리커용 구동 켜기
Datapixx('RegWrRd');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(추가 인자 없음)* | 명령 문자열 `'EnableVideoLcd3D60Hz'`만 전달 | — |

## 주의할 점

- 일반 LCD는 프레임마다 구동 전압 극성을 반전하므로 짝수·홀수 프레임의 휘도 차이가 오래 지속되면 셀에 DC 성분이 쌓여 휘도 왜곡이나 수 초간 잔상이 남을 수 있습니다.
- 120Hz 주사율로 동작하는 VIEWPixx/3D 전용 기능이며, 해당 자극 제시가 끝나면 반드시 `DisableVideoLcd3D60Hz`로 일반 픽셀 구동으로 되돌립니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-EnableVideoLcd3D60Hz](https://psychtoolbox.org/docs/Datapixx-EnableVideoLcd3D60Hz) · 확인: 2026-12-24 · 관련: [Datapixx](Datapixx.md), [Datapixx('DisableVideoLcd3D60Hz')](Datapixx-DisableVideoLcd3D60Hz.md), [Datapixx('GetVideoStatus')](Datapixx-GetVideoStatus.md), [Datapixx('RegWrRd')](Datapixx-RegWrRd.md)</sub>
