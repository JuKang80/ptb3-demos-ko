# Datapixx('DisableDacAdcLoopback') — DAC-ADC 내부 루프백 끄기

> 📘 원문 번역본: [Datapixx('DisableDacAdcLoopback') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-DisableDacAdcLoopback.md)

DAC 출력에서 ADC 입력으로 이어지는 내부 루프백을 끄고, ADC 채널이 외부 아날로그 입력 단자의 실제 전압을 읽도록 되돌리는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('Open');
Datapixx('DisableDacAdcLoopback');  % DAC→ADC 내부 루프백 해제
Datapixx('RegWrRd');                % 하드웨어 레지스터에 적용
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(추가 인자 없음)* | 명령 문자열 `'DisableDacAdcLoopback'`만 전달 | — |

## 주의할 점

- `EnableDacAdcLoopback`으로 아날로그 수집 루틴을 테스트한 뒤 실제 외부 센서 전압을 측정하기 전에 반드시 해제하고 `RegWrRd`를 호출합니다.
- ADC 수집 예제는 `DatapixxAdc*Demo` 파일들을 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-DisableDacAdcLoopback](https://psychtoolbox.org/docs/Datapixx-DisableDacAdcLoopback) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('EnableDacAdcLoopback')](Datapixx-EnableDacAdcLoopback.md), [Datapixx('GetAdcStatus')](Datapixx-GetAdcStatus.md), [Datapixx('RegWrRd')](Datapixx-RegWrRd.md)</sub>
