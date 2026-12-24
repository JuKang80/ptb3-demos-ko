# DisableKeysForKbCheck

- **원문 URL**: https://psychtoolbox.org/docs/DisableKeysForKbCheck
- **확인 날짜**: 2026-12-25
- **번역 범위**: 공식 `DisableKeysForKbCheck` 문서 전체 요약·재구성 (호출 시그니처, 인자·반환값, 사용 예시, `clear all` 초기화 주의사항, 노트북 고정 키 문제 배경 정보, 관련 함수). 단, `disablekeys` 생략 또는 빈 배열 `[]` 전달 시의 세부 동작과 `KbQueue` 등 다른 키보드 함수군 적용 여부는 원문 미기재(`미확인`).

## 개요

`DisableKeysForKbCheck`는 `KbCheck`와 `KbWait`가 무시해야 할 키들의 키 코드(keycode) 벡터를 지정하는 함수입니다. (공식 경로: `Psychtoolbox/PsychBasic/DisableKeysForKbCheck.m`)

```matlab
olddisabledkeys = DisableKeysForKbCheck([disablekeys])
```

- 특정 키가 눌린 상태로 고정(stuck)되어 있는 경우 등에 해당 키를 비활성화하는 데 유용합니다.
- 호출 시 이전에 설정되어 있던 비활성화 키 코드 집합(`olddisabledkeys`)을 반환합니다.

## 인자·반환값 및 사용 예시

| 항목 | 구분 | 설명 |
|---|---|---|
| `disablekeys` | 입력 (선택) | `KbCheck`와 `KbWait`가 무시할 키 코드(keycode) 벡터 |
| `olddisabledkeys` | 출력 | 이전에 설정되어 있던 비활성화 키 코드 집합 |

```matlab
% 키 코드 4, 6, 7에 해당하는 키를 무시하도록 설정
DisableKeysForKbCheck([4, 6, 7]);
```

- **주의 (`clear all` 초기화)**: 이 설정은 `clear all` 명령을 실행하면 빈 상태(`"empty"`)로 초기화됩니다.

## 배경 정보: 고정 키(Stuck Keys) 문제

- 일부 노트북(원문 표기 `"Laptops"`) 환경에서는 특정 키가 항상 눌린 상태(`"down"`)로 보고되는 `"stuck keys"` 문제가 발생할 수 있습니다.
- 이 문제가 생기면 `KbWait`가 대기하지 않고 즉시 반환되거나, `KbCheck`가 항상 `keyIsDown == 1`을 보고하게 됩니다.
- 주로 특수 기능 키나 시스템 기능에 제조사 고유(vendor specific) 키 코드가 할당되어 발생합니다. 예를 들어 노트북 덮개의 열림/닫힘 상태가 특정 키 코드로 보고되는 경우, 덮개가 열려 있는 동안 해당 키가 계속 눌린 상태로 감지됩니다.
- 이러한 키 코드 목록을 `DisableKeysForKbCheck`에 전달해 `KbCheck`와 `KbWait`가 무시하도록 설정함으로써 문제를 우회할 수 있습니다.
- **[역주]** 원문에 다음과 같은 표기·서식 특이점이 있습니다: (1) 복합 형용사 `"vendor specific"`에 하이픈이 빠졌습니다(`vendor-specific`이 표준). (2) 문장 중간의 `"Laptops"`·`"Laptop"`이 대문자로 표기되었습니다. (3) `"These keys or system functionality are assigned"`는 불가산 단수 명사 `functionality`와 복수 동사 `are`가 혼용되어 `system functions`로 쓰는 것이 자연스럽습니다. (4) 원문 본문 하단에 밑줄 구분선(`___...___`)이 그대로 텍스트로 렌더링되어 있습니다.

## 원문 미확인 사항

- `disablekeys` 인자를 생략하고 `DisableKeysForKbCheck()`만 호출했을 때 현재 목록을 변경 없이 조회만 하는지, 아니면 설정을 비우는지 여부: `미확인`
- 빈 벡터 `[]`를 전달해 비활성화 목록을 초기화할 수 있는지 여부(원문은 `clear all` 시 초기화된다고만 기재): `미확인`
- `KbCheck`·`KbWait` 외에 `KbPressWait`·`KbReleaseWait`·`KbStrokeWait`·`KbQueue` 계열 함수에도 이 설정이 적용되는지 여부: `미확인`

## 관련 함수 및 데모

- `FlushEvents`, `KbName`, `KbDemo`, `KbWait`, `KbCheck`, `GetChar`, `CharAvail`
