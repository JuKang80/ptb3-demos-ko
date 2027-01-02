# GetTouchDeviceIndices — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/GetTouchDeviceIndices
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [GetTouchDeviceIndices — 터치스크린·터치패드 장치 인덱스 조회](../../docs/PsychHardware/GetTouchDeviceIndices.md)

---

##### > Psychtoolbox > PsychHardware

```matlab
[touchIndices, productNames, allInfo] = GetTouchDeviceIndices([typeOnly][, touchTypeOnly][, productName][, serialNumber][, locationID])
```

`TouchXXX` 함수(`TouchQueueCreate`, `TouchEventGet` 등)로 터치 입력을 받기 위해 터치스크린, 태블릿, 터치패드 같은 터치 입력 장치를 선택할 수 있는 핸들 집합 `'touchIndices'`를 반환합니다.

또한 해당 장치들의 `productNames`와 상세 정보가 담긴 `allInfo` 구조체 배열(struct-array)도 함께 반환합니다.

### LINUX

`GetTouchDeviceIndices`는 선택적 `'typeOnly'` 인수를 통해 서로 다른 유형의 터치 장치를 선택할 수 있습니다.
`'masterPointer'`는 이른바 `"master pointer"` 장치의 인덱스만 반환합니다. 이 장치들은 화면에 표시되는 마우스 커서에 해당합니다. `'slavePointer'`는 슬레이브 포인터(slave pointer) 장치의 인덱스만 반환합니다. 터치 장치의 경우 `'slavePointer'` 장치만 정상적으로 또는 모든 기능을 갖추어 동작하는 경우가 많기 때문에, 인수를 생략하면 `typeOnly`의 기본값은 `'slavePointer'`로 설정됩니다.

### Windows

기본적인 장치 열거는 동작하지만, 실제 터치스크린만 지원되며 터치패드는 지원되지 않습니다.

### OS X

알려진 바에 따르면 OSX는 터치스크린을 의미 있는 방식으로 지원하지 않으므로, 이 함수는 현재 아무것도 반환하지 않습니다. 또한 OSX용 Psychtoolbox는 현재 터치패드 등에 대한 별도의 특별 지원을 구현하고 있지 않습니다.

---

터치 장치가 연결되어 있는 경우, 다음 선택적 일치 기준을 지정하여 반환되는 장치 집합을 제한할 수 있습니다.

- `typeOnly`: `'masterPointer'`, `'slavePointer'` 또는 `'allPointers'`. 생략하면 기본적으로 `'slavePointer'`가 사용되지만, MS-Windows에서는 `'masterPointer'`가 기본값입니다.
- `touchTypeOnly`: 터치패드는 `0`, 실제 터치스크린은 `1`.
- `product`: 대상 장치의 제품 이름(`'productNames'`에 반환되는 값과 동일).
- `serialNumber`: 대상 장치의 일련번호. 숫자가 아니라 텍스트 문자열입니다.
- `locationID`: 장치가 컴퓨터에 연결된 위치를 나타내는 숫자 ID. 이 번호는 특정 연결 포트마다 고유하도록 설계되어 있습니다. 예를 들어 장치를 컴퓨터의 동일한 USB 포트에 연결할 때마다 같은 번호가 반환됩니다. 이 값은 컴퓨터를 재부팅해도 유지되지만, 운영체제 업그레이드 후에는 유지되지 않을 수 있으며 OS 버그로 인해 전혀 유지되지 않을 수도 있으므로 환경에 따라 다를 수 있습니다.

### 참고 항목

`GetKeyboardIndices`, `GetKeypadIndices`, `GetGamepadIndices`, `GetMouseIndices`

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/GetTouchDeviceIndices.m` ([GitHub에서 최신 버전 보기](https://raw.github.com/Psychtoolbox-3/Psychtoolbox-3/beta/Psychtoolbox/PsychHardware/GetTouchDeviceIndices.m) | [변경 이력 보기](https://github.com/Psychtoolbox-3/Psychtoolbox-3/commits/beta/Psychtoolbox/PsychHardware/GetTouchDeviceIndices.m))
