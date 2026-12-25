# TouchEventGet

- **원문 URL**: https://psychtoolbox.org/docs/TouchEventGet
- **확인 날짜**: 2026-12-25
- **번역 범위**: 공식 `TouchEventGet` 문서 전체 요약·재구성 (호출 시그니처, `maxWaitTimeSecs` 대기 동작, 반환값 `event`·`nremaining`, `event` 구조체의 `Type` `0`~`5` 유형과 좌표·시간·식별자·상태 필드, OS/디스플레이 서버별 원점 차이, `Type = 5` 데이터 유실 시 복구 절차). 단, 이벤트가 없을 때의 `nremaining` 값, `maxWaitTimeSecs`의 음수/`Inf` 동작, `numValuators` 추가 필드 형식, macOS 지원 여부 및 `MappedX`/`mappedX` 실제 대소문자는 원문 미기재(`미확인`).

## 개요

`TouchEventGet`은 터치 큐의 이벤트 버퍼에서 가장 오래된 대기 이벤트를 `event`로 꺼내어 반환하고, 큐에 남아 있는 기록 이벤트 수를 `nremaining`으로 반환합니다. (공식 경로: `Psychtoolbox/PsychBasic/TouchEventGet.m`)

```matlab
[event, nremaining] = TouchEventGet(deviceIndex, windowHandle [, maxWaitTimeSecs=0])
```

- **대기 동작**: 최소 1개의 이벤트가 들어올 때까지 최대 `maxWaitTimeSecs`초 동안 대기한 뒤 포기합니다.
- **기본값(`maxWaitTimeSecs = 0`, 빈 값, 또는 생략)**: 대기하지 않고 호출 시점에 대기 중인 이벤트가 없으면 즉시 포기하며 빈 `event`를 반환합니다.
- **[역주]** `TouchQueueCreate(windowHandle, deviceNumber, ...)`와 달리 `TouchEventGet`은 첫 번째 인자가 `deviceIndex`, 두 번째 인자가 `windowHandle`로 인자 순서가 반대이므로 호출 시 주의가 필요합니다.

## 반환값 `event` 구조체

사용 가능한 이벤트가 없으면 `event`는 비어 있으며, 이벤트가 있으면 최소한 다음 필드를 포함하는 구조체로 반환됩니다.

### `Type` 필드별 이벤트 유형

| `Type` | 의미 | 주요 동작 및 참고 사항 |
|---|---|---|
| `0` | 버튼 누름/뗌 | 터치 장치에 물리적·논리적 버튼이 있는 경우 발생. `Pressed`가 누름(`1`) 또는 뗌(`0`)을 표시 |
| `1` | 단일 터치 지점 이동 | 일부 마우스패드에서 마우스 에뮬레이션이 개입할 때만 발생. `'X'`, `'mappedX'`와 `'Y'` / `'mappedY'`가 터치 지점 또는 에뮬레이션된 마우스 커서 위치를 제공 |
| `2` | 새 터치 시작 | 손가락이 터치 표면에 닿을 때 등 발생. 원문 그대로 `'X/[NormX](NormX)/mappedX'`와 `'Y/[NormY](NormY)/mappedY'`가 시작 위치를, `'Keycode'`가 이 터치 지점이 활성 상태인 동안 유지되는 고유 숫자 ID를 제공 |
| `3` | 터치 이동 | 손가락 등이 터치 표면 위를 이동할 때 발생. 새 위치를 좌표 필드로 제공하며, `'Keycode'`로 여러 손가락·도구 중 어느 것이 이동 중인지 구분 가능 |
| `4` | 터치 종료 | 손가락이나 도구를 터치 표면에서 떼었을 때 발생. 최종 위치를 좌표 필드로 제공하며, `'Keycode'`로 어느 손가락·도구가 떨어졌는지 구분 가능 |
| `5` | 터치 데이터 유실 | 다른 애플리케이션이나 GUI가 터치 입력을 가로채어 연결이 끊기고 기록 시퀀스가 불완전해진 상태 |

- **`Type = 5` 발생 시 권장 대응**: 1초 정도 대기한 뒤 원문 그대로 `[TouchEventFlush](TouchEventFlush)()`를 호출해 큐에 남은 모든 이벤트를 버리고, 현재 시행(trial)을 무효 처리합니다. 이후 실험자에게 다른 터치 앱이나 시스템 UI의 터치 제스처 인식 같은 GUI 서비스를 비활성화해 실험 데이터 수집을 방해하지 않도록 안내하는 등 시정 조치를 취합니다.
- **[역주]** 원문에서 `Type` `2`~`4` 설명의 `'X/[NormX](NormX)/mappedX'`, `'Y/[NormY](NormY)/mappedY'`와 `Type` `5` 설명의 `[TouchEventFlush](TouchEventFlush)()`는 코드 블록 내부에 마크다운 링크 문법이 그대로 노출되어 렌더링되지 않은 상태입니다. 각각 `NormX`, `NormY`, `TouchEventFlush()`를 가리킵니다.

### 좌표·시간·상태 필드

| 필드명 | 설명 |
|---|---|
| `X`, `Y` | 화면 픽셀 단위의 x, y 좌표(서브픽셀 분해능의 실수값 지원) |
| `NormX`, `NormY` | `0`~`1` 범위의 정규화 x, y 좌표. 사용할 수 없으면 상수 `0` |
| `MappedX`, `MappedY` | 전달한 `windowHandle`의 **온스크린 창** 기준 상대 x, y 좌표 |
| `Time` | 이벤트가 수신된 `GetSecs` 시각 |
| `Keycode` | 해당 터치 지점의 고유 숫자 ID. `Type = 2`에서 할당되어 `Type = 3` 동안 유지되고 `Type = 4`에서 마지막으로 사용된 뒤 소멸함. 같은 손가락을 다시 대더라도 터치 하드웨어는 동일 손가락임을 알지 못하므로 새 고유 번호가 부여됨 |
| `Pressed` | 터치 지점이 활성 상태(손가락이 화면에 닿아 있음)이면 `1`, 제거(손가락을 뗌)되면 `0` |
| `Motion` | 터치 지점(손가락)이 표면 위에서 이동 중이면 `1`, 정지 상태이면 `0` |

- **운영체제/디스플레이 서버별 `X`, `Y` 원점 차이**:
  - **MS-Windows** 및 **Linux(X11)**: `(0, 0)`은 **화면(screen)** 왼쪽 상단 모서리입니다.
  - **Linux(Wayland)**: `(0, 0)`은 해당 터치 이벤트와 연결된 **온스크린 창** 왼쪽 상단 모서리입니다.
  - 전달한 `windowHandle`의 **온스크린 창** 왼쪽 상단 기준 상대 좌표가 항상 필요하다면 `MappedX`/`MappedY`(원문 본문에서는 `mappedX`/`mappedY`)를 사용합니다.
- **[역주]** 원문에 다음과 같은 표기 불일치·어법 특이점이 있습니다:
  1. `Type` `1`~`4` 및 `X`/`Y` 설명에서는 `'mappedX'`, `'mappedY'`(소문자 `m`)로 적었으나, 하단 필드 정의에서는 `'MappedX'`, `'MappedY'`(대문자 `M`)로 표기해 대소문자가 일치하지 않습니다.
  2. `Keycode` 설명의 `"ie."`는 표준 약어 `i.e.,`에서 마침표·쉼표가 누락되었으며, `"before it goes the way of all mortal things"`는 ID 수명이 종료됨을 비유한 구어체 표현입니다.

## 원문 미확인 사항

- 대기 중인 이벤트가 없어 `event`가 비어 있을 때 `nremaining`의 반환값(`0` 여부): `미확인`
- `maxWaitTimeSecs`에 음수나 `Inf`를 전달했을 때의 동작: `미확인`
- `MappedX`/`MappedY`와 `mappedX`/`mappedY` 중 실제 반환 구조체 필드명의 정확한 대소문자: `미확인`
- `TouchQueueCreate`의 `numValuators`로 활성화되는 추가 터치 속성 필드명·형식 및 macOS 지원 여부: `미확인`

## 관련 함수

- `TouchEventFlush` (원문 본문 언급 기준; 별도 `See also` 섹션 없음)
