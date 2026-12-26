# GetKeypadIndices — 키패드 장치 인덱스 찾기

- 원문: https://psychtoolbox.org/docs/GetKeypadIndices
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
[keypadIndices, productNames, allInfos] = GetKeypadIndices([productName][, serialNumber][, locationID])
```

PsychHID는 컴퓨터에 연결된 각 USB HID 장치에 고유한 인덱스를 부여해요. GetKeypadIndices는 그중 키패드인 장치의 인덱스를 반환해요. 두 번째 반환값은 각 키패드의 제품명으로, 인덱스에 대응하는 키패드를 식별하는 데 유용해요. 세 번째 반환값은 키패드 장치의 전체 정보를 담은 셀 배열로, 예를 들어 allInfos{1}은 처음 탐지된 키패드에 대해 알려진 모든 정보를 반환해요.

원문은 "connected to you computer"라고 적어요.
[역주] "your computer"의 오타로 보여요.

키패드가 여러 개 연결돼 있으면 선택적 일치 조건으로 반환 범위를 좁힐 수 있어요. 원문은 이 조건을 "match-critera"라고 적어요.
[역주] "criteria"의 오타예요.

- product: 대상 장치의 제품명. 'productNames'로 반환되는 값이에요.
- serialNumber: 대상 장치의 일련번호. 숫자가 아니라 텍스트 문자열이에요.
- locationID: 장치가 컴퓨터에 연결된 위치를 나타내는 숫자 ID예요. 연결 포트마다 고유하다고 보며, 같은 USB 포트에 연결하면 같은 번호가 반환돼요. 재부팅 뒤에도 유지돼야 하지만 운영체제 업그레이드 뒤에는 유지되지 않을 수 있고, 운영체제 버그가 있으면 전혀 유지되지 않을 수도 있어요.

## 운영체제별

- Windows: 모든 키패드를 하나의 키패드로 취급해 서로 다른 키패드를 골라 쓸 수 없어요.

## 같이 보기
GetGamepadIndices, GetKeyBoardIndices

원문 같이 보기는 "GetKeyBoardIndices"라고 대문자 B를 써요.
[역주] 실제 함수명은 GetKeyboardIndices예요.
