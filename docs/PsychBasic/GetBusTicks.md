# GetBusTicks

- **원문 URL**: https://psychtoolbox.org/docs/GetBusTicks
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 `GetBusTicks` 문서 전체 요약·재구성 (호출 문법, OS X의 시스템 버스 틱 개념, `GetTicks`와의 차이, `GetSecs` 권장 안내, 타이밍 측정 전 주의사항, OS 9/Windows 미지원 안내, 관련 함수). 단, Linux 및 최신 macOS(Intel/Apple Silicon) 지원 여부, 반환 자료형·오버플로 동작 및 절전 시간 포함 여부는 원문 미기재(`미확인`).

## 개요

`GetBusTicks`는 시스템 시작(startup) 이후 경과한 **시스템 버스 틱(system bus ticks) 수**를 반환하는 OS X 전용 함수입니다. 버스 틱 시계의 주기는 사용 중인 CPU 모델과 클록 속도에 따라 달라집니다. 표준 시간 단위(초)로 신뢰할 수 있는 고정밀 시간 측정을 하려면 `GetBusTicks` 대신 **`GetSecs`**를 사용하도록 원문은 권장합니다. (공식 경로: `Psychtoolbox/PsychBasic/GetBusTicks.m`)

```matlab
ticks = GetBusTicks
```

| 반환값 | 설명 |
|---|---|
| `ticks` | 시스템 시작 이후 경과한 시스템 버스 틱 수 |

## `GetTicks`와의 차이 (OS X)

- `GetBusTicks`가 반환하는 버스 틱은 `GetTicks`가 반환하는 틱과 다릅니다.
- `GetBusTicks` 시계는 CPU 클록에서 직접 유도되어 빠르고 정밀하며, 일반적으로 CPU 클록 속도의 **`1/10`**보다 빠르게 동작합니다. 원문 예시로 제시된 Allen의 `1GHz G4`에서는 `GetBusTicks` 시계가 **`133 MHz`**입니다.
- 반면 `GetTicks` 시계는 느리며 항상 **`1/60.15`초** 단위입니다. 원문은 OS X에서 `GetTicks`가 구식(obsolete)이며 이전 스크립트와의 호환성만을 위해 제공된다고 설명합니다.
- **[역주]** 원문은 초기 OS X(PowerPC `1GHz G4` 시대) 기준으로 작성되었으며, `GetTicks`의 `1/60.15`초 역시 Classic Macintosh의 수직 귀선(vertical retrace) 기반 시스템 틱에서 유래한 레거시 단위입니다. 현대 PTB-3 환경에서는 `GetBusTicks`나 `GetTicks` 대신 표준 초 단위 고정밀 시계인 `GetSecs`를 사용하는 것이 권장됩니다.

## 타이밍 측정 전 주의사항 (TIMING ADVICE)

- MATLAB에서 어떤 MEX 함수나 M 파일에 **처음 접근할 때** 디스크에서 불러오는 데 **수백 밀리초(several hundred milliseconds)**가 걸리며, 변수 메모리 할당에도 시간이 소요됩니다.
- 타이밍 측정에서 이러한 지연을 제외하려면 측정 시작 전에 사용할 모든 함수를 미리 불러오고 필요한 변수도 사전에 할당해 두어야 합니다.
- MEX 파일은 작업 디렉터리를 변경하거나 `CLEAR MEX`를 호출해 플러시하기 전까지 메모리에 유지되며, M 파일과 변수는 `clear`로 지우기 전까지 메모리에 유지됩니다.

## 운영체제별 지원 현황

| 운영체제 | 원문 기재 내용 |
|---|---|
| OS X | 시스템 시작 이후 시스템 버스 틱 수 반환 지원 |
| OS 9 | `GetBusTicks`는 존재하지 않음 |
| Windows | `GetBusTicks`는 존재하지 않음 |
| Linux | 원문 미기재 (`미확인`) |

## 원문 미확인 사항

- Linux 및 최신 macOS(Intel / Apple Silicon) 환경에서의 지원 여부와 내부 클록 구현 방식: `미확인`
- `ticks` 반환값의 정확한 자료형(`double`, `uint64` 등), 카운터 오버플로(overflow) 동작 및 입력 인자 지원 여부: `미확인`
- 시스템 시작(startup) 기준 시각의 정확한 정의 및 시스템 절전(sleep) 시간 포함 여부: `미확인`

## 관련 함수

- `GetBusTicksTick`, `GetSecs`, `GetSecsTick`, `GetTicks`, `GetTicksTick`
