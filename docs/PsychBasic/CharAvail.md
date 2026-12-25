# CharAvail

- **원문 URL**: https://psychtoolbox.org/docs/CharAvail
- **확인 날짜**: 2026-12-25
- **번역 범위**: 공식 `CharAvail` 문서 전체 요약·재구성 (호출 시그니처, 반환값 `avail`·`numChars` 및 `numChars` 신뢰성 주의, 비파괴 조회 특성, 문자 지향 vs 키 입력 지향 비교, 관련 함수). 단, `ListenChar` 사전 호출 없이 단독 실행 시 자동 청취 시작 여부, `numChars`가 빈 값으로 반환되는 구체적 환경 목록, `avail`의 MATLAB 데이터 타입은 원문 미기재(`미확인`).

## 개요

`CharAvail`은 키보드 이벤트 큐에 읽을 수 있는 문자가 존재하는지 여부와, 경우에 따라 현재 큐에 쌓인 문자 개수를 반환하는 함수입니다. (공식 경로: `Psychtoolbox/PsychBasic/CharAvail.m`)

```matlab
[avail, numChars] = CharAvail
```

- 이 함수의 다양한 제약·주의점과 더 나은 대안을 확인하려면 `help ListenChar`를 주의 깊게 읽어야 합니다.

## 반환값 및 동작 특성

| 반환값 | 설명 |
|---|---|
| `avail` | 이벤트 큐에 사용 가능한 문자가 있으면 `1`, 없으면 `0` |
| `numChars` | 이벤트 큐의 현재 문자 수 (일부 시스템 구성에서는 빈 값 `empty` 반환) |

- **`numChars` 사용 주의**: `numChars`는 일부 시스템 구성에서 단순히 빈 값(empty)으로 반환될 수 있습니다. 따라서 현재 사용 중인 특정 환경에서 직접 테스트해 확인하지 않았다면 `numChars`가 의미 있는 숫자를 제공한다고 가정해 의존하면 안 됩니다.
- **비파괴 조회 (큐에서 제거하지 않음)**: `CharAvail`은 이벤트 큐에 문자가 있는지만 확인할 뿐, 실제로 문자를 큐에서 꺼내 제거하지 않습니다. 큐에서 문자를 제거하며 읽어 오려면 `GetChar`를 호출해야 합니다.
- **문자 지향 vs 키 입력 지향**: `GetChar`와 `CharAvail`은 문자 지향(character-oriented)이며 느린 반면, `KbCheck`와 `KbWait`는 키 입력 지향(keypress-oriented)이며 빠릅니다(`KbCheck` 참고).

## 원문 미확인 사항

- `ListenChar`를 사전에 호출하지 않고 `CharAvail`을 호출했을 때 키보드 입력 청취가 자동으로 활성화되는지 여부(원문은 `help ListenChar` 참고만 안내): `미확인`
- `numChars`가 빈 값으로 반환되는 구체적인 OS·MATLAB/Octave 구성 목록: `미확인`
- `avail`의 정확한 MATLAB 반환 타입(`double` vs `logical`): `미확인`

## 관련 함수 및 데모

- `GetChar`, `ListenChar`, `FlushEvents`, `KbCheck`, `KbWait`, `KbDemo`, `KbQueueDemo`
