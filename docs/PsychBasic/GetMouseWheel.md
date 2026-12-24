# GetMouseWheel

- **원문 URL**: https://psychtoolbox.org/docs/GetMouseWheel
- **확인 날짜**: 2026-12-25
- **번역 범위**: 공식 `GetMouseWheel` 문서 전체 요약·재구성 (함수 시그니처, `mouseIndex` 선택 인자, `wheelDelta` 반환값 의미, macOS·Linux·Windows 운영체제별 구현 방식 및 제약사항). 단, `wheelDelta`의 방향 부호 규약, 수평 스크롤 휠 지원 여부, 휠 마우스 미연결·잘못된 인덱스 전달 시 동작, 최신 macOS에서의 내부 큐 크기는 원문 미기재(`미확인`).

## 개요

`GetMouseWheel`은 마지막 조회 이후 휠 마우스의 휠 위치가 얼마나 변했는지를 "휠 클릭(wheel clicks)" 단위로 반환하는 함수입니다. (공식 경로: `Psychtoolbox/PsychBasic/GetMouseWheel.m`)

```matlab
wheelDelta = GetMouseWheel([mouseIndex])
```

| 항목 | 구분 | 설명 |
|---|---|---|
| `mouseIndex` | 입력 (선택) | 조회할 휠 마우스의 장치 인덱스. 생략하면 감지된 첫 번째 실제 휠 마우스를 조회 |
| `wheelDelta` | 반환값 | 마지막 조회 이후 휠 위치 변화량(단위: `"wheel clicks"`) |

## 운영체제별 동작 및 제약사항

### macOS (원문 표기: `OS X`)
- `PsychHID`를 통해 휠 마우스에 저수준(low-level)으로 접근합니다.
- **내부 큐 오버플로 주의**: 휠 상태를 충분히 자주 조회하지 않으면(원문 `"not queried frequent enough"`) 내부 큐가 넘쳐 일부 휠 이동 이벤트가 손실될 수 있으며, 그 결과 마지막 조회 이후 실제 변화량보다 작은 `wheelDelta`가 보고됩니다.
- 원문 기준 `OS X 10.4.11`에서는 운영체제가 이동 이벤트를 폐기하기 전까지 최대 **10개**의 이산 휠 이동(discrete wheel movements)만 저장할 수 있습니다.
- 저수준 코드를 사용하므로 모든 휠 마우스에서 동작하지 않을 수 있습니다.
- **[역주]** 원문에 다음 문법·표기 문제가 있습니다: (1) `"not queried frequent enough"`는 형용사 `frequent` 대신 부사 `frequently`가 맞습니다. (2) 구 OS 명칭 `"OS X"`(특히 `OS X 10.4.11` 기준의 오래된 수치)가 기재되어 있습니다.

### Linux
- `GetMouse()`의 추가 valuator(extra valuators)를 확인해 그중 하나가 마우스 휠을 나타내는지 판별한 뒤, 이전 값을 추적하여 해당 valuator의 절대 휠 위치를 변화량(`wheelDelta`)으로 변환합니다.
- **[역주]** 원문 `"translates the valuators absolute wheel position"`에 소유격 아포스트로피가 빠져 있습니다(`valuator's`가 맞습니다).

### Windows (원문 표기: `MS-Windows`)
- **미지원**: 이 함수는 Windows에서 지원되지 않으며 호출 시 오류로 실패합니다.
- **[역주]** 원문에서 각 OS 섹션 제목(`OS X: ____...`, `Linux: ____...`, `MS-Windows: ____...`)과 하단 구분선이 HTML 제목 태그가 아닌 밑줄 문자열이 포함된 일반 문단으로 렌더링되어 있습니다.

## 원문 미확인 사항

- `wheelDelta`의 부호 규약(위로 굴릴 때 양수인지 음수인지) 및 수평 스크롤 휠 지원 여부: `미확인`
- 휠 마우스가 연결되어 있지 않거나 유효하지 않은 `mouseIndex`를 전달했을 때의 반환값 또는 오류 동작: `미확인`
- 최신 macOS(Apple Silicon 포함)에서의 내부 이벤트 큐 최대 크기(원문은 `OS X 10.4.11`의 10개만 명시): `미확인`

## 관련 함수

- `GetClicks`, `GetMouseIndices`, `GetMouse`, `SetMouse`, `ShowCursor`, `HideCursor`
