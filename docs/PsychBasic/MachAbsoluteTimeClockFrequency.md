# MachAbsoluteTimeClockFrequency — macOS Mach 절대 시간 시계 주파수 조회

> 📘 원문 번역본: [MachAbsoluteTimeClockFrequency — 원문 충실 번역](../../docs-full-ko/PsychBasic/MachAbsoluteTimeClockFrequency.md)

macOS(OS X) Mach 커널의 절대 시간 기준 시계(absolute timebase clock) 주파수를 Hz 단위로 반환합니다. 실시간 스레드 우선순위 설정 시 초 단위 시간 간격을 Mach 시간 단위로 변환할 때 사용합니다.

## 자주 쓰는 예시

```matlab
timebaseFreqHz = MachAbsoluteTimeClockFrequency;
intervalSeconds = 0.010;                        % 10ms 시간 간격
intervalMachUnits = intervalSeconds * timebaseFreqHz;
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(입력 인자 없음)* | 추가 인자 없이 호출해 Mach 커널 절대 시간 기준 시계 주파수(Hz) 반환 | — |

## 주의할 점

- macOS(OS X) Mach 커널 전용 함수이며 OS 9와 Windows에서는 제공되지 않습니다.
- 반환 주파수는 CPU 모델과 시스템 하드웨어 클록 구성에 따라 달라지므로 상수로 고정하지 않고 실행 시 직접 조회합니다.
- 일반적인 OS 독립 실시간 우선순위 설정에는 저수준 Mach 단위 변환 대신 `Priority`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/MachAbsoluteTimeClockFrequency](https://psychtoolbox.org/docs/MachAbsoluteTimeClockFrequency) · 확인: 2026-12-26 · 관련: [Priority](Priority.md)</sub>
