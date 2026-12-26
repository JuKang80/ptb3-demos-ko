# GetTouchDeviceIndices — 터치 장치 인덱스 찾기

- 원문: https://psychtoolbox.org/docs/GetTouchDeviceIndices
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
[touchIndices, productNames, allInfo] = GetTouchDeviceIndices([typeOnly][, touchTypeOnly][, productName][, serialNumber][, locationID])
```

터치스크린, 태블릿, 터치패드 같은 터치 입력 장치를 TouchXXX 함수(TouchQueueCreate 등)로 고르는 데 쓰는 핸들 집합 'touchIndices'를 반환해요. 대응하는 제품명 productNames와 상세 정보가 든 allInfo 구조체 배열도 함께 반환해요.

원문은 "TouchXXX functions (TouchQueueCreate."라고 적어요.
[역주] 여는 괄호를 닫지 않은 원문 표기예요.

## 운영체제별

- Linux: 선택적 'typeOnly' 인자로 터치 장치 종류를 고를 수 있어요. 'masterPointer'는 마스터 포인터 장치의 인덱스만 반환하는데, 이는 눈에 보이는 마우스 커서에 대응해요. 'slavePointer'는 슬레이브 포인터 장치의 인덱스만 반환해요. 터치 장치에서는 흔히 'slavePointer' 장치만 제대로 동작하거나 전체 기능을 제공하므로, 인자를 생략하면 typeOnly 기본값은 'slavePointer'예요.
- Windows: 기본 장치 열거는 동작해야 하지만 진짜 터치스크린만 지원하고 터치패드는 지원하지 않아요.
- macOS: 현재 아무것도 반환하지 않아요. 아는 한 macOS가 의미 있는 방식으로 터치스크린을 지원하지 않고, macOS용 Psychtoolbox도 터치패드 등에 대한 특별한 지원을 구현하지 않았기 때문이에요.

터치 장치가 연결돼 있으면 선택적 일치 조건으로 반환 범위를 좁힐 수 있어요. 원문은 이 조건을 "match-critera"라고 적어요.
[역주] "criteria"의 오타예요.

- typeOnly: 'masterPointer', 'slavePointer', 'allPointers' 중 하나예요. 생략하면 'slavePointer'가 기본값이지만, Windows에서는 'masterPointer'가 기본값이에요.
- touchTypeOnly: 터치패드는 0, 진짜 터치스크린은 1이에요.
- product: 대상 장치의 제품명. 'productNames'로 반환되는 값이에요.
- serialNumber: 대상 장치의 일련번호. 숫자가 아니라 텍스트 문자열이에요.
- locationID: 장치가 컴퓨터에 연결된 위치를 나타내는 숫자 ID예요. 연결 포트마다 고유하다고 보며, 같은 USB 포트에 연결하면 같은 번호가 반환돼요. 재부팅 뒤에도 유지돼야 하지만 운영체제 업그레이드 뒤에는 유지되지 않을 수 있고, 운영체제 버그가 있으면 전혀 유지되지 않을 수도 있어요.

## 같이 보기
GetKeyboardIndices, GetKeypadIndices, GetGamepadIndices, GetMouseIndices
