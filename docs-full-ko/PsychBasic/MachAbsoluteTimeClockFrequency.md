# MachAbsoluteTimeClockFrequency — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/MachAbsoluteTimeClockFrequency
> 확인 날짜: 2026-12-30
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [MachAbsoluteTimeClockFrequency — macOS Mach 절대 시간 시계 주파수 조회](../../docs/PsychBasic/MachAbsoluteTimeClockFrequency.md)

---

##### > Psychtoolbox > PsychBasic

```matlab
timebaseFrequencyHz = MachAbsoluteTimeClockFrequency
```

### OS X

Mach 커널의 "절대 시간 기준 시계(absolute timebase clock)" 주파수를 반환합니다. 이 주파수는 CPU 모델과 시스템 하드웨어 시계 등 하드웨어에 따라 달라집니다.

스레드에 실시간 "시간 제약 우선순위(Time constraint priority)" 상태를 할당하는 Mach 커널 함수들은 매개변수를 Mach 시간 기준 단위(Mach time base units)로 받습니다. 스레드에 할당된 시간을 측정하는 카운터 역시 이 단위로 시간을 셉니다. `MachAbsoluteTimeClockFrequency`가 반환하는 절대 시간 기준 시계 주파수를 사용하면, 우선순위를 설정하는 함수에 전달할 초 단위 시간 간격을 절대 시간 기준 단위로 변환할 수 있습니다.

```matlab
time_interval_in_mach_units = ...
       time_interval_in_seconds * timebaseFrequencyHz;
```

Mach 절대 시간 시계에 대한 자세한 정보는 Apple Technical Q&A 1398을 참고합니다.

`http://developer.apple.com/qa/qa2004/qa1398.html`

### OS 9

Mach 시간 기준은 OS X Mach 커널만의 기능이므로, OS 9에서는 `MachAbsoluteTimeClockFrequency`가 제공되지 않습니다.

### WINDOWS

Mach 시간 기준은 OS X Mach 커널만의 기능이므로, Windows에서는 `MachAbsoluteTimeClockFrequency`가 제공되지 않습니다.

---

### 관련 항목 (See also)

`Priority`

- 원문 파일 경로: `Psychtoolbox/PsychBasic/MachAbsoluteTimeClockFrequency.m`
