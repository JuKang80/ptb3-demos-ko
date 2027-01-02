# Datapixx('EnableDoutBacklightPulse') — DOUT15 연동 백라이트 펄스 제어 켜기

> 📘 원문 번역본: [Datapixx('EnableDoutBacklightPulse') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-EnableDoutBacklightPulse.md)

VIEWPixx LCD의 LED 백라이트가 디지털 출력 비트 `DOUT15` 상태에 맞춰 켜지고 꺼지도록 연결해 마이크로초 정밀도의 순간노출(tachistoscopic) 자극 제시를 가능하게 하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('Open');
Datapixx('EnableDoutBacklightPulse');  % DOUT15 상태로 LED 백라이트 점멸 제어
Datapixx('RegWrRd');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(추가 인자 없음)* | 명령 문자열 `'EnableDoutBacklightPulse'`만 전달 | — |

## 주의할 점

- `DOUT15`를 스트로브하는 디지털 출력 스케줄과 결합하면 마이크로초 단위의 정밀한 자극 지속 시간을 구현할 수 있습니다(예제: `DatapixxTscopeDemo`).
- 실험 종료 후에는 `DisableDoutBacklightPulse`와 `RegWrRd`로 백라이트를 일반 모드로 복원합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-EnableDoutBacklightPulse](https://psychtoolbox.org/docs/Datapixx-EnableDoutBacklightPulse) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('DisableDoutBacklightPulse')](Datapixx-DisableDoutBacklightPulse.md), [Datapixx('GetDoutStatus')](Datapixx-GetDoutStatus.md), [Datapixx('RegWrRd')](Datapixx-RegWrRd.md)</sub>
