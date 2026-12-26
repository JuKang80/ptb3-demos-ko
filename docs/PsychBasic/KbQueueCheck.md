# KbQueueCheck

- **원문 URL**: https://psychtoolbox.org/docs/KbQueueCheck
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 `KbQueueCheck` 문서 전체 요약·재구성 (호출 문법, 수집 기준 구간 및 채점 이벤트 초기화 동작, 5개 반환값 의미, `KbName` 연동, `ptb_kbcheck_disabledKeys` 호환 규칙, 관련 함수). 단, `deviceIndex` 생략 시 기본 장치 규칙, 반환 배열 길이·자료형·시각 기준 시계, 뗌(release)만 발생했을 때의 `pressed` 값 및 OS별 차이는 원문 미기재(`미확인`).

## 개요

`KbQueueCheck`는 지정한 입력 장치에서 직전 `KbQueueCheck`, `KbQueueStart`, 또는 `KbQueueWait` 호출 이후 발생한 키 입력 데이터를 가져오는 함수입니다. 호출 시 이미 채점(scored)된 이벤트는 모두 비워지지만, 아직 처리 중인 미채점(unscored) 이벤트는 큐에 남아 있을 수 있습니다. (공식 경로: `Psychtoolbox/PsychBasic/KbQueueCheck.m`)

```matlab
[pressed, firstPress, firstRelease, lastPress, lastRelease] = KbQueueCheck([deviceIndex])
```

## 인자 및 반환값

### 입력 인자

| 인자 | 구분 | 기본값 | 설명 |
|---|---|---|---|
| `deviceIndex` | 선택 | `미확인` (이 페이지 미기재) | 키 입력 큐를 조회할 대상 장치 인덱스 |

- **[역주]** `KbQueueCreate` 문서에서는 같은 장치 인자를 `deviceNumber`로 표기하고 생략 또는 음수 지정 시 기본 장치(첫 번째 장치)를 사용한다고 설명하지만, 이 페이지의 시그니처에서는 `deviceIndex`로 표기하며 생략 시 기본값 규칙은 별도로 적혀 있지 않습니다.

### 반환값

| 반환값 | 설명 |
|---|---|
| `pressed` | 키가 눌렸는지 여부를 나타내는 불리언(boolean) 값 |
| `firstPress` | 직전 `KbQueueCheck` 또는 `KbQueueStart` 호출 이후 각 키가 **처음 눌린 시각**을 담은 배열 |
| `firstRelease` | 직전 `KbQueueCheck` 또는 `KbQueueStart` 호출 이후 각 키에서 **처음 손을 뗀 시각**을 담은 배열 |
| `lastPress` | 직전 `KbQueueCheck` 또는 `KbQueueStart` 호출 이후 각 키가 **가장 최근에 눌린 시각**을 담은 배열 |
| `lastRelease` | 직전 `KbQueueCheck` 또는 `KbQueueStart` 호출 이후 각 키에서 **가장 최근에 손을 뗀 시각**을 담은 배열 |

- **[역주]** 원문 도입부에서는 조회 기준 시점으로 `KbQueueCheck`, `KbQueueStart`, `KbQueueWait` 세 함수를 언급하지만, 아래 각 반환값 설명에서는 `KbQueueCheck` 또는 `KbQueueStart`만 표기하고 있습니다.

## 동작 및 사용 요령

- `firstPress`, `firstRelease`, `lastPress`, `lastRelease` 배열에서 값이 **`0`**인 원소는 직전 `KbQueueCheck` 또는 `KbQueueStart` 호출 이후 해당 키의 이벤트가 감지되지 않았음을 뜻합니다.
- 어떤 키에서 이벤트가 발생했는지 확인하려면 `KbName`을 사용합니다(예: `KbName(firstPress)`로 이벤트가 발생한 키 이름 목록 생성).
- `KbCheck`와의 호환성을 위해 `ptb_kbcheck_disabledKeys`(`help DisableKeysForKbCheck` 참고)에 저장된 키 코드는 `pressed`가 참(`true`)으로 반환되게 하지 않으며, 반환 배열에서도 `0`으로 지워집니다. 다만 원문은 이 방식보다 `KbQueueCreate` 호출 시 `keyList` 인자를 지정하는 방법을 더 나은 대안으로 권장합니다.
- **[역주]** 원문 `will not caused pressed to return as true`에서 `caused`는 `cause`의 오타입니다.

## 원문 미확인 사항

- `deviceIndex` 생략 시 기본 장치 선택 규칙 및 음수 인덱스 처리 방식(이 페이지 단독 기준): `미확인`
- 반환 배열(`firstPress`, `firstRelease`, `lastPress`, `lastRelease`)의 정확한 길이·자료형 및 타임스탬프 기준 시계(`GetSecs`와 동일 여부): `미확인`
- 키 눌림 없이 뗌(release) 이벤트만 발생했을 때의 `pressed` 값 및 `KbQueueCreate` 미호출 시 구체적 오류 동작: `미확인`
- macOS·Windows·Linux별 내부 구현 차이 및 `KbEventGet` 계열과의 이벤트 버퍼 상호작용: `미확인`

## 관련 함수

- `KbQueueCreate`, `KbQueueStart`, `KbQueueStop`, `KbQueueCheck`, `KbQueueWait`, `KbQueueFlush`, `KbQueueRelease`
