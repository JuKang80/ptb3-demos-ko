# GetTicks

- **원문 URL**: https://psychtoolbox.org/docs/GetTicks
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 `GetTicks` 문서 전체 요약·재구성 (호출 문법, 시스템 틱 정의, 고정밀 대체 함수 권장, 타이밍 조언, 관련 함수). 단, OS별 내부 구현·반환값 자료형/오버플로·절전 모드 포함 여부 및 최신 OS 지원 상태는 원문 미기재(`미확인`).

## 개요

`GetTicks`는 시스템 시작(startup) 이후 경과한 **시스템 틱(system ticks) 수**를 반환하는 함수입니다. **1 틱은 `1/60.15`초**입니다. (공식 경로: `Psychtoolbox/PsychBasic/GetTicks.m`)

```matlab
ticks = GetTicks
```

| 반환값 | 설명 |
|---|---|
| `ticks` | 시스템 시작 이후 경과한 시스템 틱 수 (1 틱 = `1/60.15`초) |

- 원문은 더 정밀한 타이밍이 필요하다면 `GetTicks` 대신 **`GetSecs`** 또는 **`WaitSecs`**를 사용하도록 안내합니다.
- **[역주]** `1/60.15`초(약 `16.625 ms`)는 구형 Classic Macintosh(Mac OS 9 이전)의 수직 귀선(vertical retrace) 기반 시스템 틱 정의에서 유래한 레거시 단위입니다. 관련 함수 `WaitTicks` 문서에서도 `"Ticks"` 계열 함수는 사용 중단(deprecated) 대상이라고 명시하고 있으며, 현대 PTB-3 실험에서는 `GetSecs` 사용이 표준입니다. 또한 아래 `See also`에 포함된 `GetBusTicks`/`GetBusTicksTick` 역시 구형 레거시 함수입니다.

## 타이밍 측정 전 주의사항 (TIMING ADVICE)

- MATLAB에서 어떤 MEX 함수나 M 파일에 **처음 접근할 때** 디스크에서 불러오는 데 **수백 밀리초(several hundred milliseconds)**가 걸리며, 변수 메모리 할당에도 시간이 소요됩니다.
- 타이밍 측정에서 이 지연을 제외하려면 측정 시작 전에 사용할 함수를 모두 미리 호출해 메모리에 올려 두고 필요한 변수도 사전 할당해야 합니다.
- MEX 파일은 작업 디렉터리를 변경하거나 `CLEAR MEX` 등으로 플러시하기 전까지, M 파일과 변수는 `clear`로 지우기 전까지 메모리에 유지됩니다.

## 원문 미확인 사항

- macOS·Windows·Linux별 내부 클록 구현 방식, 반환값의 정수/실수 여부 및 카운터 오버플로(overflow) 동작: `미확인`
- 시스템 시작(startup) 기준 시각의 OS별 정확한 정의 및 시스템 절전(sleep) 시간 포함 여부: `미확인`
- 최신 운영체제 및 PTB-3 버전에서의 지원·동작 변경 여부: `미확인`

## 관련 함수

- `WaitTicks`, `GetTicksTick`, `GetSecs`, `GetSecsTick`, `WaitSecs`, `GetChar`, `GetBusTicks`, `GetBusTicksTick`
