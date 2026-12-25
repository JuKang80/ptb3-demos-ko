# TouchEventFlush

- **원문 URL**: https://psychtoolbox.org/docs/TouchEventFlush
- **확인 날짜**: 2026-12-25
- **번역 범위**: 공식 `TouchEventFlush` 문서 전체 요약·재구성 (호출 시그니처, `deviceIndex` 인자, 이벤트 버퍼 비우기 동작, 선택 반환값 `nflushed`, 공식 소스 경로). 단, `deviceIndex` 생략 가능 여부, 빈 버퍼일 때의 반환값·자료형, 미생성·중지 상태 큐에서의 동작 및 지원 운영체제 범위는 원문 미기재(`미확인`).

## 개요

`TouchEventFlush`는 지정한 터치 큐(touch queue)의 이벤트 버퍼를 비우는 함수입니다. 해당 큐의 이벤트 버퍼에 저장되어 있던 모든 이벤트를 제거하며, 제거한 이벤트 개수를 선택 반환 인자 `nflushed`로 돌려줍니다. (공식 경로: `Psychtoolbox/PsychBasic/TouchEventFlush.m`)

```matlab
nflushed = TouchEventFlush(deviceIndex)
```

## 인자 및 반환값

### 입력 인자

| 인자 | 구분 | 기본값 | 설명 |
|---|---|---|---|
| `deviceIndex` | 필수 | — | 이벤트 버퍼를 비울 대상 터치 입력 장치 인덱스 |

### 출력값

| 반환값 | 구분 | 설명 |
|---|---|---|
| `nflushed` | 선택 | 이벤트 버퍼에서 제거된 터치 이벤트의 개수 |

- **[역주]** 같은 터치 큐 계열인 `TouchQueueCreate` 문서에서는 장치 식별 인자명을 `deviceNumber`로 표기하지만, 이 페이지의 시그니처에서는 `deviceIndex`로 표기합니다.

## 동작 요약

- 지정한 터치 큐의 이벤트 버퍼에 저장된 모든 터치 이벤트를 제거합니다.
- 선택 반환 인자 `nflushed`를 받으면 실제로 제거된 이벤트 수를 확인할 수 있습니다.

## 원문 미확인 사항

- `deviceIndex` 생략 가능 여부 및 생략 시 기본 장치 선택 동작: `미확인`
- 이벤트 버퍼가 이미 비어 있을 때 `nflushed`의 정확한 반환값(`0` 여부) 및 반환 자료형: `미확인`
- 큐가 생성되지 않았거나 `TouchQueueStop`으로 중지된 상태에서 호출했을 때의 동작 및 지원 운영체제 범위: `미확인`

## 관련 함수

- 별도 `See also` 섹션 없음 (터치 큐 계열 함수: `TouchQueueCreate`, `TouchQueueStart`, `TouchQueueStop`, `TouchQueueRelease`, `TouchEventAvail`, `TouchEventGet`)
