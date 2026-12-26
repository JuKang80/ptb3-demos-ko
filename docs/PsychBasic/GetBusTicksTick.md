# GetBusTicksTick

- **원문 URL**: https://psychtoolbox.org/docs/GetBusTicksTick
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 `GetBusTicksTick` 문서 전체 요약·재구성 (호출 문법, `GetBusTicks` 시계 주기 반환 의미, `GetSecs` 권장, `Screen('Computer')`의 `hw.busfreq` 참조 안내, OS 9/Windows 미지원 안내, 관련 함수). 단, 반환값의 명시적 단위·자료형, Linux 및 최신 macOS(Intel/Apple Silicon)에서의 지원 및 `hw.busfreq` 필드 유지 여부는 원문 미기재(`미확인`).

## 개요

`GetBusTicksTick`은 `GetBusTicks` 시계의 **주기(period)**를 반환하는 OS X 전용 함수입니다. `GetBusTicks` 시계의 주기는 사용 중인 CPU 모델과 클록 속도에 따라 달라집니다. 표준 초 단위의 신뢰할 수 있는 고정밀 타이밍이 필요하다면 `GetBusTicks` 대신 **`GetSecs`**를 사용하도록 원문은 안내합니다. (공식 경로: `Psychtoolbox/PsychBasic/GetBusTicksTick.m`)

```matlab
busTickPeriod = GetBusTicksTick
```

| 반환값 | 설명 |
|---|---|
| `busTickPeriod` | `GetBusTicks` 시계의 주기(period) |

## 클록 주파수 확인 (OS X)

- `GetBusTicksTick`은 `GetBusTicks` 시계의 주기를 반환하며, 해당 시계의 주파수(frequency)는 `Screen('Computer')`가 반환하는 구조체의 `hw.busfreq` 필드에서 확인할 수 있습니다.
- **[역주]** 원문 본문에는 "Return the period of the GetBusTicks clock."와 "GetBusTicksTick returns the period of the GetBusTicks clock." 문장이 두 문단에 걸쳐 반복 서술되어 있습니다. 또한 원문은 초기 OS X 기준으로 작성되어 `Screen('Computer')`의 `hw.busfreq` 필드를 안내하지만, 최신 macOS 및 Apple Silicon 하드웨어에서의 지원 여부와 해당 필드 유지 여부는 이 문서만으로 확인할 수 없습니다(`미확인`). 현대 PTB-3에서는 `GetSecs`와 `GetSecsTick` 사용이 표준입니다.

## 운영체제별 지원 현황

| 운영체제 | 원문 기재 내용 |
|---|---|
| OS X | `GetBusTicks` 시계의 주기 반환 지원 |
| OS 9 | `GetBusTicksTick`은 존재하지 않음 |
| Windows | `GetBusTicksTick`은 존재하지 않음 |
| Linux | 원문 미기재 (`미확인`) |

## 원문 미확인 사항

- `busTickPeriod`의 명시적 단위(초 단위 여부) 및 반환 자료형(`double` 여부): `미확인`
- Linux 및 최신 macOS(Intel / Apple Silicon) 환경에서의 지원 여부와 `Screen('Computer')` 반환 구조체의 `hw.busfreq` 필드 존재 여부: `미확인`
- 입력 인자 지원 여부 및 오류 반환 조건: `미확인`

## 관련 함수

- `GetBusTicks`, `GetSecs`, `GetSecsTick`, `Screen('Computer')`
