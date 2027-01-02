# Datapixx('DisableDoutBacklightPulse') — DOUT 백라이트 펄스 제어 끄기

> 📘 원문 번역본: [Datapixx('DisableDoutBacklightPulse') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-DisableDoutBacklightPulse.md)

VIEWPixx LCD 백라이트 LED가 디지털 출력(DOUT15) 상태의 영향을 받지 않고 일반 상태로 동작하도록 되돌리는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('Open');
Datapixx('DisableDoutBacklightPulse');  % DOUT15 연동 백라이트 제어 해제
Datapixx('RegWrRd');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(추가 인자 없음)* | 명령 문자열 `'DisableDoutBacklightPulse'`만 전달 | — |

## 주의할 점

- 순간노출(tachistoscopic) 자극 제시를 위해 `EnableDoutBacklightPulse`를 켠 뒤 실험을 종료할 때 이 명령으로 백라이트를 원상 복구합니다.
- 설정 변경 후 `RegWrRd`를 호출해야 실제 하드웨어에 적용됩니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-DisableDoutBacklightPulse](https://psychtoolbox.org/docs/Datapixx-DisableDoutBacklightPulse) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('EnableDoutBacklightPulse')](Datapixx-EnableDoutBacklightPulse.md), [Datapixx('GetDoutStatus')](Datapixx-GetDoutStatus.md), [Datapixx('RegWrRd')](Datapixx-RegWrRd.md)</sub>
