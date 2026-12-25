# PsychHID('Devices') — 연결된 HID 장치 목록

- 원문: https://psychtoolbox.org/docs/PsychHID-Devices
- 확인 날짜: 2026-12-23
- 번역 범위: 전문 (핵심 전부)

```matlab
devices = PsychHID('Devices' [, deviceClass])
```

연결된 USB HID 장치 각각을 설명하는 구조체 배열(struct array)을 반환해요.

`deviceClass`는 입력 장치의 클래스를 선택적으로 골라요. 모든 운영체제에서 지원되는 건 아니고, 지원되지 않으면 조용히 무시돼요.

Linux에서는 다음 입력 장치 클래스를 고를 수 있어요.

- 1 = MasterPointer
- 2 = MasterKeyboard
- 3 = SlavePointer
- 4 = SlaveKeyboard
- 5 = Floating slave device(떠 있는 슬레이브 장치)

`deviceClass`에 -1을 주면 키보드 큐용 기본 키보드 장치의 숫자 deviceIndex를 반환해요.

장치 속성이 모든 운영체제에서 전부 반환되는 건 아니에요. 반환된 구조체에서 속성값이 0, 빈 값, -1이면 그 정보를 반환할 수 없었다는 뜻일 수 있어요.
