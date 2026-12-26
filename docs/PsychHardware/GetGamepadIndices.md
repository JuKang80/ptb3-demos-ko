# GetGamepadIndices — 게임패드 장치 인덱스 찾기

- 원문: https://psychtoolbox.org/docs/GetGamepadIndices
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
[gamepadIndices, productNames, allInfos] = GetGamepadIndices([productName][, serialNumber][, locationID])
```

PsychHID는 컴퓨터에 연결된 각 USB HID 장치에 고유한 인덱스를 부여해요. GetGamepadIndices는 그중 게임패드인 장치의 인덱스를 반환해요. 두 번째 반환값은 각 게임패드의 제품명으로, 인덱스에 대응하는 게임패드를 식별하는 데 유용해요. 세 번째 반환값은 게임패드 장치의 전체 정보를 담은 셀 배열로, 예를 들어 allInfos{1}은 처음 탐지된 게임패드에 대해 알려진 모든 정보를 반환해요.

원문은 "connected to you computer"라고 적어요.
[역주] "your computer"의 오타로 보여요.

게임패드가 여러 개 연결돼 있으면 선택적 일치 조건으로 반환 범위를 좁힐 수 있어요. 원문은 이 조건을 "match-critera"라고 적어요.
[역주] "criteria"의 오타예요.

- product: 대상 장치의 제품명. 'productNames'로 반환되는 값이에요.
- serialNumber: 대상 장치의 일련번호. 숫자가 아니라 텍스트 문자열이에요.
- locationID: 장치가 컴퓨터에 연결된 위치를 나타내는 숫자 ID예요. 연결 포트마다 고유하다고 보며, 같은 USB 포트에 연결하면 같은 번호가 반환돼요. 재부팅 뒤에도 유지돼야 하지만 운영체제 업그레이드 뒤에는 유지되지 않을 수 있고, 운영체제 버그가 있으면 전혀 유지되지 않을 수도 있어요.

Linux X11에서는 현재 interfaceID로 다시 매핑되는데, 현재 구현에서는 locationID가 의미가 없기 때문이에요.

## 운영체제별

- Linux: 필요한 설정은 "help Gamepad"의 Linux 전용 도움말 부분을 보라고 안내해요.
- Windows: 동작하지 않아요.

## 같이 보기
GetKeyboardIndices
