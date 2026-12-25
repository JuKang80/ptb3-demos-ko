# FlushEvents

- **원문 URL**: https://psychtoolbox.org/docs/FlushEvents
- **확인 날짜**: 2026-12-25
- **번역 범위**: 공식 `FlushEvents` 문서 전체 요약·재구성 (호출 시그니처, 인자 순서 및 빈 문자열 처리, Psychtoolbox-2 하위 호환성 및 실제로 지원되는 키 입력 이벤트 범위, `ListenChar` 참고 안내). 단, 지원되지 않는 이벤트 유형 문자열 단독 전달 시 오류·경고 발생 여부 및 `KbQueue` 버퍼와의 상호 작용은 원문 미기재(`미확인`).

## 개요

`FlushEvents`는 시스템 이벤트 큐에서 지정한 종류의 이벤트를 모두 제거하는 함수입니다. (공식 경로: `Psychtoolbox/PsychBasic/FlushEvents.m`)

```matlab
FlushEvents(['mouseUp'],['mouseDown'],['keyDown'],['autoKey'],['update'],...)
```

- 이 함수의 제약·주의점과 더 나은 대안을 이해하려면 `help ListenChar`를 주의 깊게 읽어야 합니다.

## 인자 및 지원 범위

- **인자 전달 규칙**:
  - 제거할 이벤트 유형 문자열은 어떤 순서로 전달해도 됩니다.
  - 빈 문자열(`''`)은 무시됩니다.
- **실제 지원 범위 (PTB-2 하위 호환성)**:
  - Psychtoolbox-2와의 하위 호환성을 위해 `'mouseUp'`, `'mouseDown'`, `'keyDown'`, `'autoKey'`, `'update'` 등 모든 이벤트 유형 인자를 형식상 받아들입니다.
  - 그러나 실제로 키 입력 이벤트를 제거하는 경우는 **`'keyDown'`을 지정하거나 인자를 전혀 전달하지 않은 경우**뿐입니다.
  - 키 입력 이벤트 이외의 이벤트 유형은 지원되지 않습니다.

## 원문 미확인 사항

- `'mouseDown'` 등 지원되지 않는 이벤트 유형만 단독으로 전달했을 때 조용히 무시되는지, 아니면 경고·오류를 발생시키는지 여부: `미확인`
- `KbQueue` 계열 버퍼(`KbQueueFlush` 대상)에 쌓인 이벤트에도 영향을 주는지 여부: `미확인`

## 관련 함수

- `GetChar`, `CharAvail`, `FlushEvents`, `EventAvail`
  - **[역주]** 원문의 `See also` 목록에 자기 자신인 `FlushEvents`가 중복 기재되어 있습니다.
