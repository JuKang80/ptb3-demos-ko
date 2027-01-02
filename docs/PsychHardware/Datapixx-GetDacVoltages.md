# Datapixx('GetDacVoltages') — DAC 채널별 설정 전압 조회

> 📘 원문 번역본: [Datapixx('GetDacVoltages') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-GetDacVoltages.md)

모든 DAC 출력 채널에 현재 프로그래밍되어 있는 전압 목록을 반환하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('RegWrRd');
dacVoltages = Datapixx('GetDacVoltages');  % 각 DAC 채널의 현재 설정 전압(V)
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `dacVoltages` *(반환)* | 모든 DAC 출력 채널에 설정된 전압 목록 | — |

## 주의할 점

- 출력 전압을 변경할 때는 `SetDacVoltages`를 호출한 뒤 `RegWr` 또는 `RegWrRd`로 장치에 반영합니다.
- 상세 사용 예제는 `DatapixxDac*Demo` 파일들을 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-GetDacVoltages](https://psychtoolbox.org/docs/Datapixx-GetDacVoltages) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('SetDacVoltages')](Datapixx-SetDacVoltages.md), [Datapixx('GetDacRanges')](Datapixx-GetDacRanges.md), [Datapixx('RegWrRd')](Datapixx-RegWrRd.md)</sub>
