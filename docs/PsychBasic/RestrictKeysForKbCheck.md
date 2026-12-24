# RestrictKeysForKbCheck

- **원문 URL**: https://psychtoolbox.org/docs/RestrictKeysForKbCheck
- **확인 날짜**: 2026-12-25
- **번역 범위**: 공식 `RestrictKeysForKbCheck` 문서 전체 요약·재구성 (함수 시그니처, 활성 키 제한 및 전체 복원 방법, `clear all` 시 초기화 주의사항, 노트북 고정 키 문제 우회 및 macOS 성능 이점). 단, 인자 생략 호출 시 동작, `KbQueue*`·`DisableKeysForKbCheck`와의 상호작용, 잘못된 키코드 전달 시 동작은 원문 미기재(`미확인`).

## 개요

`RestrictKeysForKbCheck`는 `KbCheck`, `KbWait` 등(`KbCheck et al.`)이 검사·사용할 키보드 키를 지정한 키코드 하위 집합으로 제한하고, 이전에 설정되어 있던 활성 키 목록(`oldenablekeys`)을 반환하는 함수입니다. (공식 경로: `Psychtoolbox/PsychBasic/RestrictKeysForKbCheck.m`)

```matlab
oldenablekeys = RestrictKeysForKbCheck([enablekeys])
```

- 특정 키만 활성화해 검사 시간을 절약하거나, 의도치 않게 눌린 것으로 보고되는 키를 무시하고 싶을 때 사용합니다.

## 인자·반환값 및 기본 사용법

| 항목 | 구분 | 설명 |
|---|---|---|
| `enablekeys` | 입력 (선택) | `KbCheck`·`KbWait`가 검사할 키코드 벡터. 빈 벡터 `[]`를 전달하면 모든 키를 다시 활성화 |
| `oldenablekeys` | 반환값 | 호출 직전까지 활성화되어 있던 키코드 집합 |

```matlab
% 키코드 4, 6, 7에 해당하는 키만 활성화
RestrictKeysForKbCheck([4, 6, 7]);

% 빈 벡터를 전달해 모든 키를 다시 활성화
RestrictKeysForKbCheck([]);
```

- **초기화 주의사항**: `clear all` 명령을 실행하면 이 설정이 `"empty"`로 초기화되어 **모든 키가 다시 활성화**됩니다.
  - **[역주]** 원문에 표준 약어 `i.e.,` 대신 `"ie.,"` 표기가 두 차례 사용되었습니다.

## 배경 및 활용 이유

### 1. 노트북의 "고정된 키(stuck keys)" 문제 우회
- 일부 노트북(원문 `"Laptops"`) 환경에서는 특정 키가 항상 눌린 상태(`"down"`)로 보고되어 `KbWait`가 즉시 반환되거나 `KbCheck`가 항상 `keyIsDown == 1`을 반환하는 문제가 발생할 수 있습니다.
- 이는 특수 기능 키나 제조사 고유(원문 `"vendor specific"`) 키코드가 시스템 상태에 할당된 경우에 흔히 발생합니다. 예를 들어 노트북 덮개의 열림/닫힘 상태가 특수 키코드로 보고되어, 덮개가 열려 있는 동안 해당 키가 계속 눌린 것으로 인식될 수 있습니다.
- `RestrictKeysForKbCheck`로 실험에 필요한 키코드 하위 집합만 지정하면 나머지 원치 않는 키를 모두 무시해 이 문제를 우회할 수 있습니다.
  - **[역주]** 원문에 다음 표기·문법 오류가 있습니다: (1) 문장 중간 일반 명사 `"Laptops"`, `"Laptop"`의 불필요한 대문자 표기, (2) `"These keys or system functionality are assigned vendor specific key codes"`에서 단수 명사 `system functionality`와 복수 동사 `are`의 부자연스러운 호응, `"vendor specific"` 하이픈 누락(`vendor-specific`), `"key codes"`와 바로 뒤 `"keycode"` 표기 혼용.

### 2. macOS에서의 속도 향상
- 원문 표기 `"MacOS/X"` 시스템에서는 `KbCheck` 실행 시간이 검사해야 하는 키의 개수에 비례하므로, 검사 대상을 필요한 키로 제한하면 `KbCheck` 등의 속도가 크게 빨라집니다.
  - **[역주]** 원문에 다음 표기·렌더링 오류가 있습니다: (1) 구 OS 표기 `"MacOS/X"`(현 macOS, `MacOS`가 자동 링크 처리됨), (2) `"KbChecks"` 오기(`KbCheck` 또는 `KbCheck's`가 맞으며 존재하지 않는 `KbChecks` 문서로 링크됨), (3) 본문 하단의 밑줄 구분선(`____...`)이 일반 텍스트로 그대로 렌더링되어 있습니다.

## 원문 미확인 사항

- `enablekeys` 인자를 완전히 생략해 `RestrictKeysForKbCheck()`를 호출했을 때 현재 설정만 조회하는지, 모든 키를 재활성화하는지 여부: `미확인`
- `DisableKeysForKbCheck` 또는 `KbQueue*` 계열 함수와 병행 사용 시 우선순위 및 상호작용: `미확인`
- 유효 범위를 벗어난 키코드를 전달했을 때의 오류 처리 및 최신 macOS 환경에서의 구체적 속도 향상 폭: `미확인`

## 관련 함수

- `FlushEvents`, `KbName`, `KbDemo`, `KbWait`, `KbCheck`, `GetChar`, `CharAvail`
