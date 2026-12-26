# WaitTicks

- **원문 URL**: https://psychtoolbox.org/docs/WaitTicks
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 `WaitTicks` 문서 전체 요약·재구성 (호출 문법, 틱 정의, 타이밍 조언, Windows·OS X별 동작 및 비권장 안내, 변경 이력 요약, 관련 함수). 단, Linux 환경 동작·비정수/음수 입력 처리·반환값 유무 및 최신 OS 지원 상태는 원문 미기재(`미확인`).

## 개요

`WaitTicks`는 요청한 개수만큼의 시스템 틱(system ticks) 동안 대기하는 함수입니다. 정의상 **1 틱은 `1/60.15`초**입니다. (공식 경로: `Psychtoolbox/PsychBasic/WaitTicks.m`)

```matlab
WaitTicks(wait)
```

| 인자 | 구분 | 기본값 | 설명 |
|---|---|---|---|
| `wait` | 필수 | — | 대기할 시스템 틱 수 (1 틱 = `1/60.15`초) |

- **[역주]** `1/60.15`초(약 `16.625 ms`)는 구형 Classic Macintosh(Mac OS 9 이전)의 수직 귀선(vertical retrace) 기반 시스템 틱 정의에서 유래한 단위입니다. 아래 OS X 절의 원문 안내처럼 `"Ticks"` 계열 함수는 구식(deprecated)이므로, 현재 PTB-3에서는 `WaitTicks` 대신 고정밀 `WaitSecs`를 사용해야 합니다.

## 타이밍 측정 전 주의사항 (TIMING ADVICE)

- MATLAB에서 어떤 MEX 함수나 M 파일에 **처음 접근할 때** 디스크에서 불러오는 데 **수백 밀리초(several hundred milliseconds)**가 걸리며, 변수 메모리 할당에도 시간이 소요됩니다.
- 타이밍 측정에서 이 지연을 제외하려면 측정 시작 전에 사용할 함수를 모두 미리 호출해 메모리에 올려 두고 필요한 변수도 사전 할당해야 합니다.
- MEX 파일은 작업 디렉터리를 변경하거나 `CLEAR MEX` 등으로 플러시하기 전까지, M 파일과 변수는 `clear`로 지우기 전까지 메모리에 유지됩니다.

## 운영체제별 동작 및 주의사항

### Windows
- `WaitTicks`는 `WaitSecs.m`을 이용해 구현되며, Mac 버전과 일관성을 유지하기 위해 각 틱을 **`1/60.15`초**로 해석합니다.
- Windows 자체의 시스템 틱은 보통 `1`밀리초이고 정밀도는 시스템마다 다르지만, `WaitTicks`에서는 Windows 고유 시스템 틱을 무시하고 위 `1/60.15`초 기준을 적용합니다.

### macOS (원문 표기: OS X)
- `"Ticks"` 계열 함수는 **사용 중단(deprecated)** 대상이므로 `"Secs"` 계열 함수를 대신 사용해야 합니다.
  - 시간 측정: `GetTicks` 대신 **`GetSecs`** 사용
  - 지연 대기: `WaitTicks` 대신 **`WaitSecs`** 사용
- `"Secs"` 함수들은 OS 9, Windows, OS X에서 모두 제공되며 `"Ticks"` 함수보다 더 정밀하고 정확합니다.
- OS X에서 `WaitTicks`는 OS 9에서와 동일하게 동작하며, Psychtoolbox MEX 함수 `GetTicks`를 호출해 시스템 틱 카운트를 읽어 대기합니다.
- **[역주]** 원문의 `OS 9`·`OS X` 표기와 하단 변경 이력(`1995-06-14`~`2004-02-12`, `dhb`/`dgp`/`xmz`/`awi` — 2004년 OS X 분기 추가 및 Windows 정수 틱 대기 수정 등)은 초기 Psychtoolbox 전환기 기준으로 작성된 오래된 설명입니다. 현재 macOS/Windows/Linux 환경에서는 `WaitSecs` 사용이 표준입니다.

## 원문 미확인 사항

- Linux 환경에서의 구현 방식 및 동작 여부(원문에 Windows·OS X·OS 9만 기재): `미확인`
- `wait`에 비정수·`0`·음수를 전달했을 때의 세부 처리 규칙(2004년 이력의 Windows 정수 틱 수정 언급 외 명세) 및 반환값 유무: `미확인`
- 최신 macOS(Apple Silicon 포함)·Windows·Linux 및 최신 PTB-3 버전에서의 지원·유지 여부: `미확인`

## 관련 함수

- `GetTicks`, `GetSecs`, `WaitSecs`
