# GetMouseIndices — 마우스 장치 인덱스 찾기

- 원문: https://psychtoolbox.org/docs/GetMouseIndices
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
[mouseIndices, productNames, allInfo] = GetMouseIndices([typeOnly][, productName][, serialNumber][, locationID])
```

## 운영체제별

- macOS: PsychHID는 컴퓨터에 연결된 각 USB HID 장치에 고유한 인덱스를 부여해요. GetMouseIndices는 그중 마우스인 장치의 인덱스를 반환해요. 두 번째 반환값은 마우스의 제품명으로, 특정 인덱스에 대응하는 마우스를 식별하는 데 유용해요. 원문은 "mouses"와 "paticular"라고 적고, 전체 정보는 "For complete information on a gamepad use PsychHID('Devices')"라고 안내해요.
[역주] "mouses"는 mice, "paticular"는 particular의 오타로 보이고, gamepad는 이 페이지 문맥상 mouse의 오기로 보여요.

- Linux: 선택적 'typeOnly' 인자로 포인팅 장치 종류를 고를 수 있어요. 'masterPointer'는 이른바 마스터 포인터 장치의 인덱스만 반환하는데, 이는 눈에 보이는 마우스 커서에 대응해요. 'slavePointer'는 슬레이브 포인터 장치의 인덱스만 반환해요. KbCheck, KbWait 같은 키보드 조회 함수로 마우스 버튼 누름을 받으려면 슬레이브 포인터 장치만 쓸 수 있으니, 'typeOnly'를 'slavePointer'로 설정해 반환되는 마우스 중에서 골라요.
- Windows: 개별 마우스를 열거할 수 없어요. 연결된 모든 포인팅 장치를 하나로 합쳐진 마우스로 취급해요.

마우스가 여러 개 연결돼 있으면 선택적 일치 조건으로 반환 범위를 좁힐 수 있어요. 원문은 이 조건을 "match-critera"라고 적고, "returned mouse"라고 단수형으로 적어요.
[역주] "criteria"의 오타이며, 문맥상 복수형이 자연스러워요.

- product: 대상 장치의 제품명. 'productNames'로 반환되는 값이에요.
- serialNumber: 대상 장치의 일련번호. 숫자가 아니라 텍스트 문자열이에요.
- locationID: 장치가 컴퓨터에 연결된 위치를 나타내는 숫자 ID예요. 연결 포트마다 고유하다고 보며, 같은 USB 포트에 연결하면 같은 번호가 반환돼요. 재부팅 뒤에도 유지돼야 하지만 운영체제 업그레이드 뒤에는 유지되지 않을 수 있고, 운영체제 버그가 있으면 전혀 유지되지 않을 수도 있어요.

## 같이 보기
GetKeyboardIndices, GetKeypadIndices, GetGamepadIndices
