# MachAbsoluteTimeClockFrequency

- **원문 URL**: https://psychtoolbox.org/docs/MachAbsoluteTimeClockFrequency
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 `MachAbsoluteTimeClockFrequency` 문서 전체 요약·재구성 (호출 문법, Mach 커널 절대 시간 기준 시계 주파수 개념, 실시간 스레드 우선순위용 단위 변환 공식, Apple Technical Q&A 1398 참조, OS 9/Windows 미지원 안내, 관련 함수). 단, 반환 자료형, Linux 지원 여부 및 최신 macOS(Intel/Apple Silicon)에서의 구체적 반환값·호환성은 원문 미기재(`미확인`).

## 개요

`MachAbsoluteTimeClockFrequency`는 OS X Mach 커널의 **"절대 시간 기준 시계(absolute timebase clock)" 주파수(Hz)**를 반환하는 함수입니다. 이 주파수는 CPU 모델과 시스템 하드웨어 클록을 포함한 하드웨어 구성에 따라 달라집니다. (공식 경로: `Psychtoolbox/PsychBasic/MachAbsoluteTimeClockFrequency.m`)

```matlab
timebaseFrequencyHz = MachAbsoluteTimeClockFrequency
```

| 반환값 | 설명 |
|---|---|
| `timebaseFrequencyHz` | Mach 커널 절대 시간 기준 시계의 주파수(Hz) |

- **[역주]** 원문 `The frequency depends your  hardware`에는 전치사 `on` 누락 및 공백 중복 오타가 있습니다.

## 실시간 스레드 우선순위와 단위 변환 (OS X)

- 스레드에 실시간 **"시간 제약 우선순위(Time constraint priority)"** 상태를 부여하는 Mach 커널 함수들은 매개변수를 Mach 시간 기준(time base) 단위로 받습니다. 스레드에 할당된 시간을 측정하는 카운터 역시 이 단위로 시간을 셉니다.
- 우선순위를 설정하는 함수에 전달할 시간 간격을 초 단위에서 Mach 절대 시간 기준 단위로 변환할 때 `MachAbsoluteTimeClockFrequency`가 반환한 주파수를 사용합니다.

```matlab
time_interval_in_mach_units = ...
    time_interval_in_seconds * timebaseFrequencyHz;
```

- Mach 절대 시간 시계에 대한 추가 정보로 원문은 Apple Technical Q&A 1398(`http://developer.apple.com/qa/qa2004/qa1398.html`)을 안내합니다.
- **[역주]** 원문 문장 `pass to functions which set which set priority:`에는 `which set`이 중복 기재된 오타가 있습니다. 또한 안내된 Apple Technical Q&A 1398 링크는 2004년 기준 구 HTTP 주소이며, 문서 전체가 구 명칭(`OS X`, `OS 9`) 기준으로 작성되어 있습니다.

## 운영체제별 지원 현황

| 운영체제 | 원문 기재 내용 |
|---|---|
| OS X | Mach 커널 절대 시간 기준 시계 주파수 반환 지원 |
| OS 9 | Mach 시간 기준은 OS X Mach 커널 전용 기능이므로 미제공 |
| Windows | Mach 시간 기준은 OS X Mach 커널 전용 기능이므로 미제공 |
| Linux | 원문 미기재 (`미확인`) |

## 원문 미확인 사항

- `timebaseFrequencyHz`의 정확한 반환 자료형(`double` 등) 및 입력 인자 지원 여부: `미확인`
- Linux 환경에서의 제공 여부(Mach 커널 전용 특성상 미제공 추정이나 원문에 별도 기재 없음): `미확인`
- 최신 macOS(Intel / Apple Silicon) 및 최신 PTB-3 버전에서의 구체적 반환값과 호환성 동작: `미확인`

## 관련 함수

- `Priority`
