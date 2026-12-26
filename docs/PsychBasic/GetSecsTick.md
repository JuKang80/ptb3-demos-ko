# GetSecsTick

- **원문 URL**: https://psychtoolbox.org/docs/GetSecsTick
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 `GetSecsTick` 문서 전체 요약·재구성 (호출 문법, 반환값 의미, 공식 소스 경로 및 관련 함수). 단, OS별 구체적 틱 해상도 수치·내부 구현 방식·반환 자료형 및 최신 OS 동작 변경 여부는 원문 미기재(`미확인`).

## 개요

`GetSecsTick`은 `GetSecs` 시계의 **1 틱(tick)**이 몇 초에 해당하는지(초 단위의 분수 값)를 반환하는 함수입니다. (공식 경로: `Psychtoolbox/PsychBasic/GetSecsTick.m`)

```matlab
tickDuration = GetSecsTick
```

## 반환값

| 반환값 | 설명 |
|---|---|
| `tickDuration` | `GetSecs` 시계 1 틱의 길이(초 단위의 분수 값, `fraction of a second`) |

- `GetSecs`가 사용하는 시스템 고정밀 시계의 최소 시간 단위(해상도)를 초 단위로 확인할 때 사용합니다.
- **[역주]** 원문 하단의 `See also`에 포함된 `WaitTicks`, `GetTicks`, `GetTicksTick`, `GetBusTicks`, `GetBusTicksTick`은 구버전(Mac OS 9 / 초기 OS X) 호환용 레거시 타이밍 함수들입니다. 현대 PTB-3 실험에서는 고정밀 `GetSecs`·`WaitSecs` 계열을 사용하는 것이 표준입니다.

## 원문 미확인 사항

- macOS·Windows·Linux별 `tickDuration`의 대표 수치 및 내부 클록 조회 API 구현 방식: `미확인`
- 반환값의 정확한 자료형(`double` 여부) 및 입력 인자 지원 여부: `미확인`
- 최신 운영체제 및 하드웨어(Apple Silicon 등)에서의 반환값·정밀도 변경 여부: `미확인`

## 관련 함수

- `GetSecs`, `WaitTicks`, `GetTicks`, `GetTicksTick`, `GetBusTicks`, `GetBusTicksTick`
