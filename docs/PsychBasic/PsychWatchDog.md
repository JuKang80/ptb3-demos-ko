# PsychWatchDog

- **원문 URL**: https://psychtoolbox.org/docs/PsychWatchDog
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 `PsychWatchDog` 문서 전체 요약·재구성 (호출 문법, GNU Octave 전용 워치독 타이머 및 오류 핸들러 개념, 활성화 조건, `CTRL + .` 및 타임아웃 시 온스크린 창 자동 닫기 동작, 4가지 호출 패턴, 중단 키 조합 변경 예시, 공식 소스 경로). 단, 운영체제별 지원 범위, 3개 이상 키코드 벡터 전달 시 동작 및 반환값 유무는 원문 미기재(`미확인`).

## 개요

`PsychWatchDog`는 **GNU Octave 환경**에서 Psychtoolbox용 워치독 타이머(watchdog timer)와 오류 핸들러를 제공하는 함수입니다. 원문 기준으로 **MATLAB 런타임 환경에서는 아직 지원되지 않습니다.** (공식 경로: `Psychtoolbox/PsychBasic/PsychWatchDog.m`)

```matlab
PsychWatchDog([heartbeat]);
```

## 동작 원리

`PsychWatchDog`를 활성화해 두면, 다음과 같이 **Octave가 사용자 입력을 기다리는 상태**가 되는 즉시 워치독이 작동합니다.

- 스크립트 내부의 키보드 입력 명령에서 사용자 입력을 대기할 때
- 스크립트가 정상 종료된 뒤 명령 프롬프트가 활성화될 때
- 스크립트가 오류로 종료되거나 사용자의 `CTRL+C` 인터럽트로 중단되어 명령 프롬프트가 활성화될 때

워치독이 작동하는 동안 다음 조건 중 하나가 충족되면 열려 있는 모든 **온스크린 창**을 자동으로 닫습니다.

1. 사용자가 중단 키 조합(기본값: `CTRL + .`)을 누른 경우
2. 타임아웃(`heartbeat > 0`)이 설정되어 있고, 스크립트로부터 마지막 생존 신호(heartbeat)가 전달된 뒤 해당 시간보다 오래 경과한 경우

- **[역주]** 원문 본문에는 `as soon an Octave waits`(접속사 `as`의 오타 `an`)와 소유격 아포스트로피가 빠진 표기(`a users CTRL+C`, `the users script`)가 있습니다.

## 사용 방법

| 호출 형태 | 역할 |
|---|---|
| `PsychWatchDog(0)` | 스크립트 시작 시 워치독 활성화. 타임아웃은 설정하지 않고 `CTRL + .` 키 조합 감지만 켬 |
| `PsychWatchDog(heartbeat)` (`heartbeat > 0`) | 스크립트 시작 시 워치독 활성화 및 타임아웃을 `heartbeat`초로 설정 |
| `PsychWatchDog;` (인자 없음) | 스크립트 실행 중 주기적으로 호출해 코드가 정상 동작 중임을 알림. Octave가 입력 대기 상태일 때 마지막 호출 후 `heartbeat`초가 지나면 워치독이 발동하여 모든 창을 닫음 |
| `PsychWatchDog(-1);` | 스크립트 종료 시 워치독 비활성화 |
| `PsychWatchDog(keyCodeVector)` | `KbName`으로 얻은 **최소 2개 이상의 키코드 벡터**를 전달해 중단 키 조합을 `CTRL + .` 대신 다른 2키 조합으로 변경 |

### 중단 키 조합 변경 예시

예를 들어 중단 키 조합을 `ESCAPE` + `q`로 바꾸려면 다음과 같이 호출합니다.

```matlab
PsychWatchDog([KbName('ESCAPE'), KbName('q')]);
```

- **[역주]** 원문은 키코드 벡터 인자를 `"a vector of at least 2 keycodes"`로 설명하면서도 바로 뒤에 `"arbitrary two key combination"`이라고 적고 있습니다. 3개 이상의 키코드를 전달했을 때 처음 2개만 사용하는지 모든 키 동시 입력을 요구하는지는 원문에 명시되어 있지 않습니다(`미확인`).

## 원문 미확인 사항

- Linux·macOS·Windows 각 운영체제에서의 GNU Octave 지원 범위 및 최신 MATLAB 버전에서의 지원 추가 여부: `미확인`
- 3개 이상의 키코드 벡터를 전달하거나 `-1` 이외의 음수 값을 전달했을 때의 구체적 처리 동작: `미확인`
- 반환값 존재 여부 및 워치독 발동 시 오프스크린 창·텍스처·키보드 큐 등 온스크린 창 외 자원의 정리 범위: `미확인`

## 관련 함수

- `KbName` (원문 예시 내 참조; 별도 `See also` 섹션 없음)
