# Datapixx('EnableDacAdcLoopback') — DAC-ADC 내부 루프백 켜기

> 📘 원문 번역본: [Datapixx('EnableDacAdcLoopback') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-EnableDacAdcLoopback.md)

DAC 출력 채널에 설정한 전압을 ADC 입력 채널로 내부 연결해 시뮬레이션 아날로그 파형으로 수집·분석 코드를 테스트할 수 있게 하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('Open');
Datapixx('EnableDacAdcLoopback');   % DAC→ADC 내부 루프백 켜기
Datapixx('RegWrRd');                % 하드웨어 레지스터에 적용
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(추가 인자 없음)* | 명령 문자열 `'EnableDacAdcLoopback'`만 전달 | — |

## 주의할 점

- 내부 채널 매핑은 고정되어 있습니다: `DAC0` → 짝수 `ADC0/2/4/6/8/10/12/14`, `DAC1` → 홀수 `ADC1/3/5/7/9/11/13/15`, `DAC2` → `REF0`, `DAC3` → `REF1`.
- 테스트가 끝나고 실제 외부 아날로그 입력을 측정할 때는 `DisableDacAdcLoopback`으로 반드시 해제합니다(예제: `DatapixxAdc*Demo`).

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-EnableDacAdcLoopback](https://psychtoolbox.org/docs/Datapixx-EnableDacAdcLoopback) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('DisableDacAdcLoopback')](Datapixx-DisableDacAdcLoopback.md), [Datapixx('GetAdcStatus')](Datapixx-GetAdcStatus.md), [Datapixx('RegWrRd')](Datapixx-RegWrRd.md)</sub>
