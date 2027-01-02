# GetMouseIndices — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/GetMouseIndices
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [GetMouseIndices — 연결된 마우스·포인팅 장치 인덱스 조회](../../docs/PsychHardware/GetMouseIndices.md)

---

##### > Psychtoolbox > PsychHardware

```matlab
[mouseIndices, productNames, allInfo] = GetMouseIndices([typeOnly][, productName][, serialNumber][, locationID])
```

### OS X

`PsychHID`는 컴퓨터에 연결된 각 USB HID 장치에 고유한 인덱스를 부여합니다. `GetMouseIndices`는 이러한 HID 장치 가운데 마우스(mouse)에 해당하는 장치들의 인덱스를 반환합니다. 각 마우스의 제품 이름은 두 번째 반환 인수로 제공되며, 특정 인덱스와 연결된 마우스를 식별하는 데 유용합니다. 게임패드에 대한 전체 정보를 보려면 `PsychHID('Devices')`를 사용합니다.

### LINUX

`GetMouseIndices`는 선택적 `'typeOnly'` 인수를 통해 서로 다른 유형의 포인팅 장치를 선택할 수 있습니다.
`'masterPointer'`는 이른바 `"master pointer"` 장치의 인덱스만 반환합니다. 이 장치들은 화면에 표시되는 마우스 커서에 해당합니다. `'slavePointer'`는 슬레이브 포인터(slave pointer) 장치의 인덱스만 반환합니다. 마우스 버튼 클릭을 가져오기 위해 `KbCheck`, `KbWait` 같은 키보드 조회 함수를 사용하려면 슬레이브 포인터 장치만 사용할 수 있습니다. 즉, `'typeOnly'`를 `'slavePointer'`로 설정했을 때 반환되는 마우스 중에서 선택해야 합니다.

### WINDOWS

`GetMouseIndices`는 개별 마우스를 열거할 수 없습니다. 연결된 모든 포인팅 장치가 하나의 통합된 마우스로 취급됩니다.

---

여러 대의 마우스가 연결되어 있는 경우, 다음 선택적 일치 기준을 지정하여 반환되는 마우스 집합을 제한할 수 있습니다.

- `product`: 대상 장치의 제품 이름(`'productNames'`에 반환되는 값과 동일).
- `serialNumber`: 대상 장치의 일련번호. 숫자가 아니라 텍스트 문자열입니다.
- `locationID`: 장치가 컴퓨터에 연결된 위치를 나타내는 숫자 ID. 이 번호는 특정 연결 포트마다 고유하도록 설계되어 있습니다. 예를 들어 장치를 컴퓨터의 동일한 USB 포트에 연결할 때마다 같은 번호가 반환됩니다. 이 값은 컴퓨터를 재부팅해도 유지되지만, 운영체제 업그레이드 후에는 유지되지 않을 수 있으며 OS 버그로 인해 전혀 유지되지 않을 수도 있으므로 환경에 따라 다를 수 있습니다.

### 참고 항목

`GetKeyboardIndices`, `GetKeypadIndices`, `GetGamepadIndices`

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/GetMouseIndices.m` ([GitHub에서 최신 버전 보기](https://raw.github.com/Psychtoolbox-3/Psychtoolbox-3/beta/Psychtoolbox/PsychHardware/GetMouseIndices.m) | [변경 이력 보기](https://github.com/Psychtoolbox-3/Psychtoolbox-3/commits/beta/Psychtoolbox/PsychHardware/GetMouseIndices.m))
