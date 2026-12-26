# GetTicksTick

- **원문 URL**: https://psychtoolbox.org/docs/GetTicksTick
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 `GetTicksTick` 문서 전체 요약·재구성 (호출 문법, 반환 주기 정의, 공식 소스 경로 및 관련 함수). 단, 반환값의 자료형·부동소수점 정밀도, 입력 인자 처리 및 OS별·최신 버전 동작 변경 여부는 원문 미기재(`미확인`).

## 개요

`GetTicksTick`은 `GetTicks` 시계의 주기(period)를 초 단위로 반환하는 함수입니다. 이 주기는 정의상 항상 **`1/60.15`초**입니다. (공식 경로: `Psychtoolbox/PsychBasic/GetTicksTick.m`)

```matlab
tickPeriod = GetTicksTick
```

## 반환값

| 반환값 | 설명 |
|---|---|
| `tickPeriod` | `GetTicks` 시계의 1 틱 주기 (정의상 항상 `1/60.15`초) |

- **[역주]** `1/60.15`초(약 `16.625 ms`)는 구형 Classic Macintosh(Mac OS 9 이전)의 수직 귀선(vertical retrace) 기반 시스템 틱 정의에서 유래한 고정 상수입니다. `"Ticks"` 계열 함수(`GetTicks`, `WaitTicks`, `GetTicksTick`)와 `See also`에 언급된 `GetBusTicks`/`GetBusTicksTick`은 구버전 호환용 레거시 함수이며, 현재 PTB-3에서는 고정밀 시계인 `GetSecs` 및 `GetSecsTick` 사용이 권장됩니다.

## 원문 미확인 사항

- 반환값 `tickPeriod`의 정확한 자료형(`double` 여부)·부동소수점 반올림 정밀도 및 입력 인자 지원 여부: `미확인`
- 운영체제(macOS·Windows·Linux)별 구현 차이 및 최신 PTB-3 버전에서의 유지 여부: `미확인`

## 관련 함수

- `GetTicks`, `GetSecs`, `GetSecsTick`, `GetBusTicks`, `GetBusTicksTick`
