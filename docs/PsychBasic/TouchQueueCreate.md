# TouchQueueCreate

- **원문 URL**: https://psychtoolbox.org/docs/TouchQueueCreate
- **확인 날짜**: 2026-12-25
- **번역 범위**: 공식 `TouchQueueCreate` 문서 전체 요약·재구성 (호출 시그니처, `windowHandle`·`deviceNumber`·`numSlots`·`numValuators`·`keyList`·`flags` 인자, 큐 오버플로 주의사항, 생성 후 터치 큐 제어 함수 흐름). 단, 반환값 유무, 지원 운영체제 범위, `keyList`의 구체적 형식, 동일 장치에 중복 생성 시 동작 및 큐 해제 함수(`TouchQueueRelease`) 언급은 원문 미기재(`미확인`).

## 개요

`TouchQueueCreate`는 터치스크린, 태블릿, 터치 표면(touch surface), 터치패드 같은 터치 입력 장치로부터 터치 입력을 수신하기 위한 터치 큐(touch queue)를 생성하는 함수입니다. (공식 경로: `Psychtoolbox/PsychBasic/TouchQueueCreate.m`)

```matlab
TouchQueueCreate(windowHandle, deviceNumber [, numSlots=100000][, numValuators=auto][, keyList=all][, flags=0])
```

- **[역주]** 원문 시그니처에서 선택 인자 대괄호 사이(`[, numSlots=100000][, numValuators=auto][, keyList=all][, flags=0]`)에 공백이 생략되어 있습니다.

## 인자

| 인자 | 구분 | 기본값 | 설명 |
|---|---|---|---|
| `windowHandle` | 필수 | — | 터치 입력을 수신할 대상 `Screen()` **온스크린 창** 핸들 |
| `deviceNumber` | 필수 | — | 터치 입력 장치 핸들. 원문 그대로 `GetTouchDeviceIndices()`로 터치 장치를 열거할 수 있음(`"GetTouchDeviceIndices() allows to enumerate touch devices."`) |
| `numSlots` | 선택 | `100000` | 터치 이벤트를 저장할 입력 슬롯 수. 큐에 `numSlots`개를 초과하는 이벤트가 쌓이지 않도록 충분히 자주 비워야 하며, 초과 시 큐는 새 이벤트 저장을 중단하고 정보를 유실함 |
| `numValuators` | 선택 | `auto` (장치가 제공하는 수) | 이벤트당 저장할 선택적 터치 장치 속성(valuator)의 개수 |
| `keyList` | 선택 | `all` (모든 버튼 허용) | 터치 장치의 물리적 버튼(또는 가상 버튼) 입력도 함께 수신할 때 허용할 버튼 목록. 원문 그대로 설명은 `KbQeueCreate`를 참고하라고 안내함 |
| `flags` | 선택 | `0` | 선택적 플래그. 현재까지 터치 입력에서는 사용되지 않음 |

- **[역주]** 원문에 다음과 같은 오타 및 어법 특이점이 있습니다:
  1. `"GetTouchDeviceIndices() allows to enumerate"`는 목적어가 생략된 어법으로, 표준 영어에서는 `allows you to enumerate` 또는 `allows enumerating`이 자연스럽습니다.
  2. `keyList` 설명의 `"See KbQeueCreate for explanation."`은 `KbQueueCreate`의 오타(`u` 누락)이며, 공식 문서 페이지의 하이퍼링크 대상도 `KbQeueCreate`로 잘못 연결되어 있습니다.

## 생성 후 사용 흐름

터치 큐를 생성한 뒤에는 다음 함수들로 터치 데이터 수집을 제어합니다.

1. **`TouchQueueStart()`**: 터치 데이터 수집 시작
2. **`TouchEventAvail()`**: 현재 대기 중인 이벤트 개수 조회
3. **`TouchEventGet()`**: 큐에서 터치 이벤트 가져오기
4. **`TouchEventFlush()`**: 큐에 쌓인 이벤트 비우기
5. **`TouchQueueStop()`**: 터치 데이터 수집 중지

## 원문 미확인 사항

- 함수 호출 시 반환값 유무: `미확인`
- 지원 운영체제 및 디스플레이 서버 요구 사항(예: Linux/Windows/macOS별 지원 여부): `미확인`
- `keyList` 인자의 정확한 벡터 길이·자료형 규격(원문은 `KbQueueCreate` 참고만 안내): `미확인`
- 이미 큐가 생성된 장치에 `TouchQueueCreate`를 다시 호출했을 때의 동작 및 큐 해제(`TouchQueueRelease` 등) 절차: `미확인`

## 관련 함수

- `GetTouchDeviceIndices`, `TouchQueueStart`, `TouchQueueStop`, `TouchEventFlush`, `TouchEventAvail`, `TouchEventGet`, `KbQueueCreate` (원문 본문 언급 기준; 별도 `See also` 섹션 없음)
